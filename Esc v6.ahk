/*
Set Up:
    Press F6
    Bring mouse to desired position
        You may wish to bring up a menu to
        find the desired position, and then 
        close it before recording clicks
    Click 3x, may change mouse position if desired
*/


url := 'https://reddit.com/r/AutoHotkey/new/'
MsgBox(http('Post', url))

http(verb, url, body) {
    ; https://learn.microsoft.com/en-us/windows/win32/winhttp/winhttprequest
    web := ComObject('WinHttp.WinHttpRequest.5.1')
    web.Open(verb, url)
    web.Send(body)
    web.WaitForResponse()
    return web.ResponseText
}

global Positions

f6::
KeyWait, LButton, D
MouseGetPos, xpos1, ypos1
sleep 1000

KeyWait, LButton, D
MouseGetPos, xpos2, ypos2
sleep 1000

KeyWait, LButton, D
MouseGetPos, xpos3, ypos3
sleep 1000

Positions := [xpos1, ypos1, xpos2, ypos2, xpos3, ypos3]
Return

global suspended := false

; Shift + F6 to toggle hotkeys
+f6::
if suspended {
    http('POST', 'http://localhost:3000/chicken', {suspended: false})
}
if !suspended {
    http('POST', 'http://localhost:3000/chicken', {suspended: true})
}
Suspend


PerformClicks() {
    send {esc}
    sleep 1
    MouseClick, left, Positions[1], Positions[2] ; First position
    sleep 1

    send {esc}
    ; sleep 1
    ; MouseClick, left, Positions[3], Positions[4] ; Second position
    ; sleep 1

    ; send {esc}
    ; sleep 1
    ; MouseClick, left, Positions[5], Positions[6] ; Third position
    ; sleep 1
    
    Return
}

; Windows Key + Escape
#Esc::PerformClicks()

XButton1:: ; mouse_back
^XButton1:: ; Ctrl + mouse_back
+XButton1:: ; Shift + mouse_back
!XButton1:: ; Alt + mouse_back
^!XButton1:: ; Ctrl + Alt + mouse_back
+!XButton1:: ; Shift + Alt + mouse_back
+^XButton1:: ; Shift + Ctrl + mouse_back
+^!XButton1:: ; Shift + Ctrl + Alt + mouse_back
PerformClicks()

; MButton:: ; ; Middle Mouse Button
; ^MButton:: ; ; Ctrl + Middle Mouse Button
; +MButton:: ; Ctrl + Middle Mouse Button
; !MButton:: ; Alt + Middle Mouse Button
; ^!MButton:: ; Ctrl + Alt + Middle Mouse Button
; +!MButton:: ; Shift + Alt + Middle Mouse Button
; +^MButton:: ; Shift + Ctrl + Middle Mouse Button
; +^!MButton:: ; Shift + Ctrl + Alt + Middle Mouse Button
; PerformClicks()