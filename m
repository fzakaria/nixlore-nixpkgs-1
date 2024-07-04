From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `tcal` (from `gcal` package): `gcal: No such file or directory`
Date: Thu, 04 Jul 2024 16:28:16 +0000
Message-ID: <324609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324609
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `tcal` fails.

### Steps To Reproduce
1. Install `gcal`
2. Run `tcal`
3. Error:
```
tcal: error during program execution of `gcal'
gcal: No such file or directory
```
### Expected behavior
No error, it should work.
`gcal` works fine:
```
      July 2024
 Su Mo Tu We Th Fr Sa
     1  2  3  4  5  6
  7  8  9 10 11 12 13
 14 15 16 17 18 19 20
 21 22 23 24 25 26 27
 28 29 30 31       
```
### Screenshots
n/a

### Additional context
n/a

### Notify maintainers
@romildo

### Metadata
Built on commit `2527c6de5cf5d0131cdb15312576999dd1c09a5c`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/324609
