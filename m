From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Polis: init
Date: Fri, 28 Jun 2024 05:56:15 +0000
Message-ID: <323093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323093
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds both the package and module for https://pol.is/, allowing you to self-host it!

Thanks a lot to @JulienMalka for the initial version. It's still a bit WIP, but not much :)

## Things done
- [x] Built `pkgs.polis` on `x86_64-linux` (there's binaries for each service that needs to be run, but they need the proper environment variables to work)
- [x] Tested the NixOS module in an ad-hoc way
- [ ] Wrote a NixOS test

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/323093
base-commit: 44677ecde6c8a7a7e32f9a2709c316975bf89a60
