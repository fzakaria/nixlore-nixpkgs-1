From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Euro symbol not displayed on console (consider adding console.keyMapToggle)
Date: Thu, 04 Apr 2024 02:47:53 +0000
Message-ID: <301419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301419
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is no straightforward way to get euro symbol in nixos console.

In classic Linux distribution (as Arch Linux) it is possible to set option `KEYMAP_TOGGLE` to "euro2" but this option doesn't exists in [console](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=console). 

This configuration can be done with `localectl set-keymap` too but this is not allowed on Nixos.

I tried several workaround found on the internet nothing works.  On X and Xayland the symbol appears but not on virtual console. This is error prone especially on password setup, since input are hidden to the user when prompted.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  try to produce an euro symbol from the virtual console with a keyboard layout allowing this,

### Expected behavior

Having the possibility to set keymap toggle from nixos configuration. This is I think the best solution. 

Or something else if you want...


### Notify maintainers
@l0b0 @rnhmjoj @Artturin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5648.44733514b72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(mik): `""`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301419
