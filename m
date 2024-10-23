From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coordgenlibs: mae file is not installed
Date: Wed, 23 Oct 2024 20:36:28 +0000
Message-ID: <350788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350788
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to build rPackages.ChemmineOB. It uses openbabel, which requires coordgenlibs. Here's the log of the build failure: https://hydra.nixos.org/build/270017105/nixlog/1

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix build nixpkgs#rPackages.ChemmineOB
2. ls -R /nix/store/id5d4i3pr5v80r754gnpbwlyawipslmb-coordgenlibs-3.0.2/

### Expected behavior
Could we install the missing `templates.mae` file anywhere in $out?

### Notify maintainers
@rmcgibbo

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350788
