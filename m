From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] starsector: refactor, initial modding infrastructure
Date: Tue, 29 Oct 2024 22:09:32 +0000
Message-ID: <352214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352214
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was originally a much larger PR, but as the `TODO` in mods.nix will tell you, I was unable to package the mods themselves in an automated way.

- Does your standard refactor: by-name migration, formatting, and a few other things as detailed in the [commit message](https://github.com/NixOS/nixpkgs/pull/352214/commits/5de106ad7734326131fa8cee8f3cc51737ab542a).
- Adds a new function, `mkStarsectorMod`, available inside the `starsector.passthru` attributes, which is *probably* an abuse of `by-name`, but [I just think it's neat](https://youtu.be/J2eud_tEIj8?t=6)!
  - End users can then produce their own derivations with their own mods.

## Things done


- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - Only manual testing is available.
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review pr 352214`.
- [x] Tested basic functionality of all binary files (`./result/bin/starsector`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352214
base-commit: a3a8b0fbfb8dc700982a1d4fe6078e92b8042c54
