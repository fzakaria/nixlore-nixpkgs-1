From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .grimshot-wrapped: line 41: grep: command not found
Date: Mon, 27 May 2024 19:35:45 +0000
Message-ID: <315172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315172
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
+  ➜ grimshot  --wait 10 copy area
/nix/store/40ksqa56psf2qm1v4chsqyvdl4fhj6ph-grimshot-0-unstable-2024-01-20/bin/.grimshot-wrapped: line 41: grep: command not found
```
### Steps To Reproduce
Steps to reproduce the behavior:
add --wait to your command, for instance: ` ➜ grimshot  --wait 10 copy area`

### Expected behavior
no warning

on nixos unstable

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
GitHub: https://github.com/NixOS/nixpkgs/issues/315172
