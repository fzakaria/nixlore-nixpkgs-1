From: "MarvinJWendt" <MarvinJWendt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Wed, 17 Dec 2025 13:54:48 +0000
Message-ID: <350410.c3665471093@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-3665471093
X-GitHub-Login: MarvinJWendt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for me, but with node 25.2.1 (unstable nixpkgs):

```
Failed tests:
out/Release/node /nix/var/nix/builds/nix-3542-441566659/node-v25.2.1/test/parallel/test-dgram-udp6-link-local-address.js
out/Release/node /nix/var/nix/builds/nix-3542-441566659/node-v25.2.1/test/parallel/test-inspector-ip-detection.js
make: *** [Makefile:589: test-ci-js] Error 1
```

```
not ok 4571 parallel/test-dgram-udp6-link-local-address
  ---
  duration_ms: 361102.79800
  severity: fail
  exitcode: -15
  stack: |-
    timeout
```


```
not ok 4638 parallel/test-inspector-ip-detection
  ---
  duration_ms: 360145.00800
  severity: fail
  exitcode: -15
  stack: |-
    timeout
    [test] Testing /json/list
    [err] Debugger listening on ws://0.0.0.0:62839/14ff66b7-1c0f-424b-ad42-1de071e16ade
    [err] For help, see: https://nodejs.org/en/docs/inspector
    [err] 
```

---

[log.txt](https://github.com/user-attachments/files/24214657/log.txt)
