From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mount -t <TAB> autocomplete is broken. Looks for kernel modules in the wrong place
Date: Thu, 20 Jun 2024 08:13:54 +0000
Message-ID: <321194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321194
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`mount` autoccompleter doesn't autocomplete filesystems anymore

### Steps To Reproduce
```
[root@utm:~]# mount -t ls: cannot access '/lib/modules/6.6.33/kernel/fs': No such file or directory
^C
```
### Expected behavior

`mount`'s autocompleter looks for `/run/current-system/lib/modules` not `/lib/modules`

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321194
