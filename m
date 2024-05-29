From: "SolidRhino" <SolidRhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: difftastic
Date: Wed, 29 May 2024 13:33:06 +0000
Message-ID: <315634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315634
X-GitHub-Login: SolidRhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. nix shell nixpkgs#difftastic (on macOS Sonoma 14.5)

### Build log

[log](https://gist.github.com/SolidRhino/bb41f7de71609d11c19baf65695f19fb)

### Additional context

This problem occurs on macOS Sonoma 14.5 after the removal of the patch for mimalloc.

### Notify maintainers

@matthiasbeyer
@figsoda
@ethancedwards8 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315634
