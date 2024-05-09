From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-generate-from-cpan.nix fails at Wide characters
Date: Thu, 09 May 2024 16:06:22 +0000
Message-ID: <310372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310372
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

"Wide character in print at /nix/store/8f23fl5nx7p9w7grxsqc2dr9hzk8a10l-nix-generate-from-cpan-3/bin/.nix-generate-from-cpan-wrapped line 461." in output

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#nix-generate-from-cpan Mojo::Pg

### Expected behavior
A clear and concise description of what you expected to happen.
No error message in output

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@eelco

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
GitHub: https://github.com/NixOS/nixpkgs/issues/310372
