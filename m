From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Sat, 11 Jan 2025 15:38:52 +0000
Message-ID: <372911.c2585305911@nixpkgs.nixlore.dev>
In-Reply-To: <372911@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#issuecomment-2585305911
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Updated version template
       > Updated minify go file
       > Compiled Downloader WASM module
       > Compiled E2E WASM module
       > Copied wasm_exec.js
       > Copied go.mod
       > Copied openapi.json
       > Building subPackage ./cmd/gokapi
       > Running phase: checkPhase
       > ?    github.com/forceu/gokapi/cmd/gokapi     [no test files]
       > Running phase: installPhase
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-gokapi-1.9.6.drv-0/ in /nix/store/jgr5x5kbmw68jw3fvy1w7nirly37cxq0-gokapi-1.9.6...
       > patching script interpreter paths in /nix/store/jgr5x5kbmw68jw3fvy1w7nirly37cxq0-gokapi-1.9.6
       > stripping (with command strip and flags -S) in  /nix/store/jgr5x5kbmw68jw3fvy1w7nirly37cxq0-gokapi-1.9.6/bin
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 1.9.6 in the output of the command /nix/store/jgr5x5kbmw68jw3fvy1w7nirly37cxq0-gokapi-1.9.6/bin/gokapi --version
       > panic: open /etc/protocols: operation not permitted
       >
       > goroutine 1 [running]:
       > modernc.org/libc/honnef.co/go/netdb.init.0()
       >   modernc.org/libc@v1.61.4/honnef.co/go/netdb/netdb.go
```
