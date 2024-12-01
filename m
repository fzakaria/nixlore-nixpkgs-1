From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.hvplot
Date: Sun, 01 Dec 2024 14:54:22 +0000
Message-ID: <360786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360786
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

aarch64-darwin

```
nix build github:nixos/nixpkgs/3b5e1da6b9652d80c9b487bb715484c88eacfb7c#python3Packages.hvplot
```

## Build log

https://gist.github.com/n8henrie/8a5d476e38ac77b194609b8623314f5d

## Additional context



## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/3ljzzvxvvc4galpxpxrpz9xv916j9639-source`

## Notify maintainers

None listed -- looks like @costrouc created the package

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360786
