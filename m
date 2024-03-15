From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electrum: unable to use hardware wallet
Date: Fri, 15 Mar 2024 18:02:59 +0000
Message-ID: <296216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296216
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot use hardware wallet with electrum from nixos-unstable channel

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to use hardware wallet with electrum (either via creating wallet or loading a wallet)
2. :x: on "Choose Hardware Device" screen, be presented with debug error

### Expected behavior
- A list of connected hardware wallets when at least one is connected

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/37040543/88c3e760-1d68-48b7-831b-2d6276796a1d)

### Additional context
Issue is not present in package from nixos-23.11 channel
hardware wallet used: Ledger Nano X

### Notify maintainers

@joachifm, @np, @prusnak

### Metadata
```console
wroclaw in ~ 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.7, NixOS, 23.11 (Tapir), 23.11.5060.617579a78725`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(wroclaw): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296216
