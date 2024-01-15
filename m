From: "arichtman" <arichtman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: btop on darwin
Date: Mon, 15 Jan 2024 11:20:41 +0000
Message-ID: <281107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281107
X-GitHub-Login: arichtman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. build `btop` on x86_64-darwin

### Build log

[gist link](https://gist.github.com/arichtman/5d9f00b0a6b61ac2d490b0f6beb0ba77)

### Additional context

Thanks for looking!

Broken commit: `ea780f3de2d169f982564128804841500e85e373`
Working commit: `e97b3e4186bcadf0ef1b6be22b8558eab1cdeb5d`

### Notify maintainers

@rmcgibbo 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"darwin"`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281107
