From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tact: init at 1.6.7
Date: Fri, 25 Apr 2025 22:09:17 +0000
Message-ID: <401419.r2795390125@nixpkgs.nixlore.dev>
In-Reply-To: <401419@nixpkgs.nixlore.dev>
References: <401419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401419#pullrequestreview-2795390125
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fails with
```
       > no configure script, doing nothing
       > Running phase: buildPhase
       > downloading https://npm.dev-internal.org/@aashutoshrathi/word-wrap/-/word-wrap-1.2.6.tgz
       > downloading https://npm.dev-internal.org/@ampproject/remapping/-/remapping-2.3.0.tgz
       > downloading https://npm.dev-internal.org/@assemblyscript/loader/-/loader-0.9.4.tgz
       > downloading https://npm.dev-internal.org/@babel/code-frame/-/code-frame-7.26.2.tgz
       > node:events:496
       >       throw er; // Unhandled 'error' event
       >       ^
       >
       > Error: read ECONNRESET
       >     at TLSWrap.onStreamRead (node:internal/stream_base_commons:216:20)
       > Emitted 'error' event on ClientRequest instance at:
       >     at emitErrorEvent (node:_http_client:104:11)
       >     at TLSSocket.socketErrorListener (node:_http_client:518:5)
       >     at TLSSocket.emit (node:events:518:28)
       >     at emitErrorNT (node:internal/streams/destroy:170:8)
       >     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
       >     at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
       >   errno: -104,
       >   code: 'ECONNRESET',
       >   syscall: 'read'
       > }
       >
       > Node.js v22.14.0
```
