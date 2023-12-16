From: "bitfoo1" <bitfoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patool not installable on Darwin aarch64 platform
Date: Sat, 16 Dec 2023 15:39:13 +0000
Message-ID: <274750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274750
X-GitHub-Login: bitfoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At the moment it is not possible to install `patool` on my Mac M1 cause `zpaq` is not available at the moment.
It would be awsome if I could disable installation of `zpaq` by overriding the `compression-utilities`. 

I also could be that I am missing how to do that. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#patool`

### Expected behavior
Install `patool`

### Notify maintainers
@marius851000 

### Metadata
Please run `nix run nixpkgs#nix-info -- -m` and paste the result.

```console
- system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274750
