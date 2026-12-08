
const express = require('express');

const app = express();

app.get('/', (req, res) => {
    res.send('Hello, World! From NTI AiOps');
});

app.listen(8000, '0.0.0.0', () => {
    console.log('Server is running on port 8000');
});
