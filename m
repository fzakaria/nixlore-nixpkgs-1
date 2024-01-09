From: "arichtman" <arichtman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Alacritty 0.13.0 on x86_64-darwin
Date: Tue, 09 Jan 2024 09:39:25 +0000
Message-ID: <279778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279778
X-GitHub-Login: arichtman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. Build Alacritty 0.13.0 off `unstable` on `x86_64-darwin`, I had `24fe8bb4f552ad3926274d29e083b79d84707da6`

### Build log

[Nix log](https://gist.github.com/arichtman/57c6fa599be6c78b30ab9eee00a40494)

### Additional context

Thanks for all the hard work!

Commit that works for me: `63143ac2c9186be6d9da6035fa22620018c85932`

### Notify maintainers

@Br1ght0ne @Mic92 

### Metadata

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
GitHub: https://github.com/NixOS/nixpkgs/issues/279778
