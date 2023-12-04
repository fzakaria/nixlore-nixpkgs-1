From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Emacs_Magit_doesn=E2=80=99t_work_on_23.11?=
Date: Mon, 04 Dec 2023 11:49:22 +0000
Message-ID: <272019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272019
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When on tries to open magit on 23.11 you get the `^L` in the output and the commands aren’t working as expected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to 23.11
2. Start Emacs and Magit in a Git repo of your choice.
3. Try to select a commit for example.

### Expected behavior
The commit diff should be shown.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/2287221/432dc0b0-c499-4c56-a1d8-b6ddaae454ac)

### Additional context
The issue is already fixed upstream but requires some changes in Nixpkgs:
- https://github.com/magit/magit/issues/5011
- https://github.com/magit/magit/issues/5011#issuecomment-1836861539

### Notify maintainers

@AndersonTorres
@adisbladis
@Atemu 
@jwiegley
@lovek323
@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.20231202.933d7dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/chi01x4fh8hx7wwh0rqd7m1c8583iyhv-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272019
