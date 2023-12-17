From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwitalk: init at 0.5.1
Date: Sun, 17 Dec 2023 20:31:30 +0000
Message-ID: <269182.c1859275843@nixpkgs.nixlore.dev>
In-Reply-To: <269182@nixpkgs.nixlore.dev>
References: <269182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269182#issuecomment-1859275843
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both i and ofborg seem to struggle fetching the pnpm deps:
```
┃        > FetchError: request to https://registry.npmjs.org/@vanilla-extract/private/-/private-1.0.3.tgz failed, reason: unable to get local issuer certificate
┃        >     at ClientRequest.<anonymous> (/nix/store/y3mxy318cr8cl26saysfwqbxbcwb31lb-pnpm-8.10.5/lib/node_modules/pnpm/dist/pnpm.cjs:73734:18)
┃        >     at ClientRequest.emit (node:events:514:28)
┃        >     at TLSSocket.socketErrorListener (node:_http_client:495:9)
┃        >     at TLSSocket.emit (node:events:526:35)
┃        >     at emitErrorNT (node:internal/streams/destroy:151:8)
┃        >     at emitErrorCloseNT (node:internal/streams/destroy:116:3)
┃        >     at process.processTicksAndRejections (node:internal/process/task_queues:82:21)
┃        > Progress: resolved 925, reused 0, downloaded 0, added 0
```
