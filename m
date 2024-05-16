From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claws-mail: missing icons
Date: Thu, 16 May 2024 06:39:35 +0000
Message-ID: <312138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312138
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Icons disappeared from the claws-mail interface.

### Steps To Reproduce

Open claws-mail

### Expected behavior

Icons should appear, at least where there is no text to replace them.

### Screenshots

![20240516_08h34m44s_grim](https://github.com/NixOS/nixpkgs/assets/8182846/473919fa-43d9-477d-a64e-d7a773da2174)
![20240516_08h34m24s_grim](https://github.com/NixOS/nixpkgs/assets/8182846/483eb078-c16c-426e-8b4f-01d02432bbba)
![20240516_08h34m09s_grim](https://github.com/NixOS/nixpkgs/assets/8182846/80de87ab-b4ee-4c3b-9716-d4dd332b4e6f)
![20240516_08h33m46s_grim](https://github.com/NixOS/nixpkgs/assets/8182846/fdc950c5-babb-4c72-94a1-069a1c61ddfb)

### Additional context

I'm running it under `sway`.

This happened after my last channel update, so it seems to be recent.

### Notify maintainers

@fpletz @globin @orivej @oxzi @ajs124

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05pre624623.062ca2a9370a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/home/fgaz/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312138
