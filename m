From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome: many apps don't react at ctrl+backspace
Date: Tue, 18 Jun 2024 14:36:14 +0000
Message-ID: <320799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320799
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Weird to define, but hitting `Ctrl`+`Backspace` in a graphical app generally removes one word.

For some reason, on NixOS, many GNOME apps don't react properly to that key combination. Instead, they just delete one letter.

Some of them:

- Geary
- GNOME Settings

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open GNOME Settings.
2. Hit search button.
3. Write a word.
4. Hit `Ctrl`+`Backspace`
5. Only last letter disappears.

### Expected behavior
Whole word removed.

### Additional context
Coming from Fedora, I don't remember having this problem there.

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.05 (Uakari), 24.05.20240615.752c634`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/mcwr2j04fikfsrsaq76f4bviinvl6zql-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320799
