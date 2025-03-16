From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: open-policy-agent on aarch64-linux
Date: Sun, 16 Mar 2025 12:20:55 +0000
Message-ID: <390371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390371
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

nix-build -A open-policy-agent

bumped in https://github.com/NixOS/nixpkgs/pull/385970

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292715867

### Relevant log output

```console
2025/03/15 12:35:05 http: TLS handshake error from 127.0.0.1:51500: remote error: tls: bad certificate
2025/03/15 12:35:05 http: TLS handshake error from 127.0.0.1:51508: remote error: tls: bad certificate
2025/03/15 12:35:05 http: TLS handshake error from 127.0.0.1:51522: remote error: tls: bad certificate
2025/03/15 12:35:05 http: TLS handshake error from 127.0.0.1:51526: remote error: tls: bad certificate
2025/03/15 12:35:05 http: TLS handshake error from 127.0.0.1:48556: read tcp 127.0.0.1:40513->127.0.0.1:48556: use of closed network connection
--- FAIL: TestInterQueryCache_ClientError (0.00s)
    --- FAIL: TestInterQueryCache_ClientError/no_raised_errors (1.16s)
        http_test.go:3447: Expected exactly 1 call to HTTP server, got 0
```

### Additional context

_No response_

### System metadata

see hydra log

### Notify maintainers

@nlewo @06kellyjac 

CC: @SuperSandro2000 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390371
