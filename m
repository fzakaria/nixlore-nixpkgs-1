From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanomsg: 1.1.5 -> 1.3.0
Date: Sat, 12 Dec 2026 17:06:16 +0000
Message-ID: <601422.c7656144599@nixpkgs.nixlore.dev>
In-Reply-To: <601422@nixpkgs.nixlore.dev>
References: <601422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601422#issuecomment-7656144599
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev HEAD --skip-package-regex '(.*\.)?(or-tools|ortools|slothy|openroad|librelane)'`
Commit: `1e65c4bb15ee14fd11335e8b4c70f51991dd438c`

---
### `x86_64-linux`

  ⏩ 8 packages skipped on request (or-tools and its dependents, to save build time):

- or-tools
- openroad
- librelane
- slothy
- python313Packages.ortools
- python314Packages.ortools
- python313Packages.slothy
- python314Packages.slothy

  ⏩ 3 packages marked as broken and skipped:

- haskellPackages.continuum
- haskellPackages.continuum-client
- haskellPackages.nanomsg

  ✅ 13 packages built:

- chickenPackages_5.chickenEggs.nanomsg
- criterion
- haskellPackages.nanomsg-haskell
- nanomsg
- neuropil
- python313Packages.nanomsg
- python314Packages.nanomsg
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- siril
- ubridge
- umr

Assisted by Claude Code (Claude Opus 5.5).
