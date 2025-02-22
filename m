From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kicad: 8.0.8 -> 9.0.0
Date: Sat, 22 Feb 2025 04:40:14 +0000
Message-ID: <384150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384150
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release announcement: https://www.kicad.org/blog/2025/02/Version-9.0.0-Released/

Beyond updating the refs/shas, I needed to add protobuf and nng as dependencies. I also switched it to Ninja, as that is recommended by the KiCad docs (https://dev-docs.kicad.org/en/build/linux/index.html#_ninja).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: n/a - tested on NixOS unstable
- [ ] Tested, as applicable: N/A, not a lib or a function
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. *(processing)*
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  Smoke test of project binaries (from `kicad`, `kicad-testing`, and `kicad-unstable`), including first setup and libraries
- 25.05 Release Notes: these have been reverted in the past when I added them, let me know if I should make them.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/384150
base-commit: 21931cc8f7cd33304a846cec3d2312f0f714101d
