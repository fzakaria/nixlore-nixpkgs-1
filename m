From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BlackBox Terminal doesn't seems to support Sixel
Date: Wed, 08 May 2024 20:03:23 +0000
Message-ID: <310193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310193
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The latest version of blackbox-terminal, from the [unstable branch](https://github.com/NixOS/nixpkgs/pull/309253). It does not have support for sixel, neither does the stable version terminal.

### Expected behavior
Open any image like nixos.six or similar.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/10554636/c902f55d-b616-483f-a553-10d11a42d0eb)

### Additional context
I searched if there were any similar problems, and although I found other issues, none concerning the problem itself.

### Notify maintainers
@chuangzhu @linsui 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240507.b211b39`
 - multi-user?: `yes`

 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/f0ssy3p6898x9k880l23mhd0fl6rvrb2-source`
```

---

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310193
