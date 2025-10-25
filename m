From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Sat, 25 Oct 2025 03:26:03 +0000
Message-ID: <350410.c3445582947@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-3445582947
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the original reporter gist, the error is slightly different:

```
not ok 1792 parallel/test-inspector-ip-detection
  ---
  duration_ms: 545.45200
  severity: fail
  exitcode: 1
  stack: |-
    [test] Testing /json/list
    [err] Debugger listening on ws://0.0.0.0:53331/700b46f6-b09b-4741-9d1a-7d80db031951
    [err] For help, see: https://nodejs.org/en/docs/inspector
    [err] 
    Error: socket hang up
        at Socket.socketOnEnd (node:_http_client:530:25)
        at Socket.emit (node:events:531:35)
        at endReadableNT (node:internal/streams/readable:1698:12)
        at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
      code: 'ECONNRESET'
    }
    1
  ...
```
