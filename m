From: "Zonsopkomst" <Zonsopkomst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnucash: Since Last Run - Status Change Issue
Date: Wed, 24 Jan 2024 21:17:51 +0000
Message-ID: <283602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283602
X-GitHub-Login: Zonsopkomst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After last rebuild, when I attempt to change the status of a transaction (for example 'Reminder' to 'To-Create') the correct transaction's status either does not occur, or a change to the status occurs on a different transaction.  It does not appear consistent as it occurs with some, but not others.

Thanks for your help.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Gnucash, attempt to change Since Last Run... transaction status.  Above issue occurs.

### Expected behavior
The transaction status should change to 'Reminder,' 'To-Create,' or 'Postponed' based on what is selected.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/73287303/b1fbd32c-9c8c-4707-a895-317fa24621cb)

### Additional context
None

### Notify maintainers
@domenkozar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 9 paths will be fetched (0.89 MiB download, 10.54 MiB unpacked):
  /nix/store/kmjsaxkgqvv02x6lzqf06yi8fxffj050-ed-1.19
  /nix/store/h5pshzq92r2xcv6w1p10cmkar4nyv0xp-file-5.45
  /nix/store/azkk9647ivcaa29fpb8viwj879q7yjw4-gnu-config-2023-07-31
  /nix/store/9dh2csn531by6b1vr9jv85v4k17xwkid-gnumake-4.4.1
  /nix/store/kajzlkh8kydmflf8ir8iid9ig0zrd90n-nix-info
  /nix/store/pinwlz7294p37d2sbkdpjildzxii42vv-patch-2.7.6
  /nix/store/znqwpxy9jlxcgi2ms2hga0ch87bbbr9g-patchelf-0.15.0
  /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux
  /nix/store/6g3mnziija245czxdqvs4k4sc6lad0sw-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/azkk9647ivcaa29fpb8viwj879q7yjw4-gnu-config-2023-07-31' from 'https://cache.nixos.org'...
copying path '/nix/store/kajzlkh8kydmflf8ir8iid9ig0zrd90n-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/kmjsaxkgqvv02x6lzqf06yi8fxffj050-ed-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/h5pshzq92r2xcv6w1p10cmkar4nyv0xp-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/9dh2csn531by6b1vr9jv85v4k17xwkid-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/znqwpxy9jlxcgi2ms2hga0ch87bbbr9g-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6g3mnziija245czxdqvs4k4sc6lad0sw-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/pinwlz7294p37d2sbkdpjildzxii42vv-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(zonsopkomst): `"nixos"`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283602
