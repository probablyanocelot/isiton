const http = require('http');

// Create an HTTP server
const startServer = () => {
  const server = http.createServer((req, res) => {
    if (req.method === 'GET' && req.url === '/status') {
      res.writeHead(200, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ status: 'App is running', emoji: '✔️' }));
    } else if (req.method === 'POST' && req.url === '/chicken') {
      // Collect the body data
      let body = '';
      req.on('data', chunk => {
        body += chunk.toString();
      });

      req.on('end', () => {
        if (!body.suspended) {
          // Send a message to the renderer to show the check emoji
          win.webContents.send('update-emoji', '✔️');
          res.writeHead(200, { 'Content-Type': 'text/plain' });
          res.end('Check emoji displayed');
        } else if (body.suspended) {
          // Send a message to the renderer to show the cancel emoji
          win.webContents.send('update-emoji', '❌');
          res.writeHead(200, { 'Content-Type': 'text/plain' });
          res.end('Cancel emoji displayed');
        } else {
          res.writeHead(400, { 'Content-Type': 'text/plain' });
          res.end('Invalid body content');
        }
      });
    } else {
      res.writeHead(404, { 'Content-Type': 'text/plain' });
      res.end('Not Found');
    }
  });

  const PORT = 3000; // Define the port to listen on
  server.listen(PORT, () => {
    console.log(`Server is listening on http://localhost:${PORT}`);
  });
};

module.exports = { startServer };