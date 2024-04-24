From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waypoint: remove
Date: Wed, 24 Apr 2024 14:03:17 +0000
Message-ID: <306539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306539
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Project was archived upstream and package contains multiple security vulnerabilities.

Following vulnerabilities were found:
```
Vulnerability #1: GO-2024-2687
Vulnerability #2: GO-2024-2611
Vulnerability #3: GO-2024-2554
Vulnerability #4: GO-2024-2466
Vulnerability #5: GO-2024-2456
Vulnerability #6: GO-2023-2402
Vulnerability #7: GO-2023-2153
Vulnerability #8: GO-2023-2102
Vulnerability #9: GO-2023-1571
Vulnerability #10: GO-2023-1547
Vulnerability #11: GO-2022-1167
Vulnerability #12: GO-2022-1166
Vulnerability #13: GO-2022-1165
Vulnerability #14: GO-2022-1144
```
Full govulncheck output: https://gist.github.com/katexochen/209afc3c1d0a8f4a42b9fd5afbbd7b10

[Archiving announcement:](https://www.hashicorp.com/blog/a-new-vision-for-hcp-waypoint)

> As we work towards realizing our updated vision for Waypoint, we are re-architecting Waypoint to simplify its development, deployment, and end-user experience. The new architecture is a significant departure from the previous approach, and is focused entirely on delivering HCP Waypoint as a software-as-a-service (SaaS) offering. As such, we are ending the active development of the legacy version of Waypoint, but the archived version of the source code and repository will remain available to use on [GitHub](https://github.com/hashicorp/waypoint).

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/306539
base-commit: db7ab0edce51447670429b474e595174b3ac43c7
