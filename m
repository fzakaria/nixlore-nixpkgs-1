From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fpc on x86_64-darwin
Date: Fri, 08 Dec 2023 17:40:43 +0000
Message-ID: <272960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272960
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build fpc` on x86_64-darwin

### Build log

https://hydra.nixos.org/build/241122256/nixlog/3

Relevant bit is multiple errors akin to

```
strip -no_uuid …
strip: error: unknown argument '-n'
```

### Additional context

Possibly a result of https://github.com/NixOS/nixpkgs/issues/234710

### Notify maintainers

@7c6f434c

### Metadata

Hydra

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272960
