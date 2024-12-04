From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "workflows/eval: Add the eval summary as a comment"
Date: Wed, 04 Dec 2024 08:04:28 +0000
Message-ID: <361388.c2516472566@nixpkgs.nixlore.dev>
In-Reply-To: <361388@nixpkgs.nixlore.dev>
References: <361388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361388#issuecomment-2516472566
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a version that add the eval summary to the `Things done` lists of the PR template https://github.com/NixOS/nixpkgs/compare/master...azuwis:nixpkgs:push-rnzsmkkzkums, example:

- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [Eval summary](https://github.com/azuwis/nixpkgs/actions/runs/12155052065?pr=15)
  - package: added 0, removed 0, changed 61
  - rebuild: linux 0, darwin 61

Demo https://github.com/azuwis/nixpkgs/pull/15

I think it's pretty elegant, no notifications, occupy only a little space.

Before opening a PR, I'd like to know what you think.
