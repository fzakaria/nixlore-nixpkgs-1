From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyphernetes: init at v0.17.0
Date: Sun, 05 Jan 2025 17:11:28 +0000
Message-ID: <369554.c2571692323@nixpkgs.nixlore.dev>
In-Reply-To: <369554@nixpkgs.nixlore.dev>
References: <369554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369554#issuecomment-2571692323
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/1xsmd3wh5p0872nsmd4nm1g01sjsdm8z-cyphernetes-web-ui-pnpm-deps.drv' failed with exit code 1;
       last 25 log lines:
       > Progress: resolved 344, reused 0, downloaded 0, added 0
       >  WARN  GET https://registry.npmjs.org/has-flag/-/has-flag-3.0.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       > Progress: resolved 344, reused 0, downloaded 0, added 0
       >  WARN  GET https://registry.npmjs.org/aria-query/-/aria-query-5.3.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       > Progress: resolved 344, reused 0, downloaded 0, added 0
       >  WARN  GET https://registry.npmjs.org/supports-color/-/supports-color-5.5.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       > Progress: resolved 344, reused 0, downloaded 0, added 0
       >  WARN  GET https://registry.npmjs.org/picocolors/-/picocolors-1.1.0.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       > Progress: resolved 344, reused 0, downloaded 0, added 0
       >  WARN  GET https://registry.npmjs.org/color-convert/-/color-convert-2.0.1.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       > Progress: resolved 344, reused 0, downloaded 0, added 0
       >  WARN  GET https://registry.npmjs.org/@babel/code-frame/-/code-frame-7.25.7.tgz error (UNABLE_TO_GET_ISSUER_CERT_LOCALLY). Will retry in 1 minute. 1 retries left.
       > Progress: resolved 344, reused 0, downloaded 0, added 0
       >  UNABLE_TO_GET_ISSUER_CERT_LOCALLY  request to https://registry.npmjs.org/chalk/-/chalk-4.1.2.tgz failed, reason: unable to get local issuer certificate
       >
       > FetchError: request to https://registry.npmjs.org/chalk/-/chalk-4.1.2.tgz failed, reason: unable to get local issuer certificate
       >     at ClientRequest.<anonymous> (/nix/store/1zf44gijyhydwf3h5bb73ksma9kbra17-pnpm-9.15.2/libexec/pnpm/dist/pnpm.cjs:66979:18)
       >     at ClientRequest.emit (node:events:518:28)
       >     at emitErrorEvent (node:_http_client:103:11)
       >     at TLSSocket.socketErrorListener (node:_http_client:506:5)
       >     at TLSSocket.emit (node:events:530:35)
       >     at emitErrorNT (node:internal/streams/destroy:170:8)
       >     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
       >     at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
       > Progress: resolved 344, reused 0, downloaded 0, added 0
       For full logs, run 'nix log /nix/store/1xsmd3wh5p0872nsmd4nm1g01sjsdm8z-cyphernetes-web-ui-pnpm-deps.drv'.
error: 1 dependencies of derivation '/nix/store/079981nv4dq6y917yhk2q35mwlqlf7g0-cyphernetes-web-ui-0.14.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0p8vvaa3xa0pxvp4d4bvms0sbqw38m5f-cyphernetes-0.14.0-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/fhjha8krn44mp5z7qkkz9drx79lv7pw4-cyphernetes-0.14.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/26g7zd1zbjczl00wh8h5043z3c9j92fr-review-shell.drv' failed to build
```
