From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6ct custom palette not being applied in dolphin
Date: Wed, 13 Nov 2024 07:02:30 +0000
Message-ID: <355602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355602
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

the qt6ct custom palette is not being applied in dolphin; just the default theme is applied.

### Steps To Reproduce

Steps to reproduce the behavior:

1. pick `windows` style in qt6ct
2. select `darker` as the colorscheme
3. apply

### Expected behavior

the selected color palette should be applied

### Screenshots

![Screenshot_2024-11-12-23-52-28](https://github.com/user-attachments/assets/d444c2c6-a340-4b6c-a12f-db1aa557ce7d)


### Additional context

- on qbitorrent qt6 the custom palette works
- i have tried setting the kde colorscheme in `~/.config/kdeglobals` but that does not work for dolphin
  - on kdeconnect settings the kdeglobals solution works
- might be relevant: https://github.com/prasanthrangan/hyprdots/issues/1843

### Notify maintainers


@Scrumplex
@Flakebi 

@K900 

### Metadata

Please insert the output of running `nix-shell -p nix-info --run "nix-info -m"` below this line

```sh
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Lix, like Nix) 2.91.1
- nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355602
