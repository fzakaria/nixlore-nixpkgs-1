From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluebubbles: init at 1.15.4
Date: Sun, 04 May 2025 21:15:39 +0000
Message-ID: <404147.r2813566613@nixpkgs.nixlore.dev>
In-Reply-To: <404147@nixpkgs.nixlore.dev>
References: <404147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404147#pullrequestreview-2813566613
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x84_64-linux
- [x] executables tested on x84_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ x `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [ ] ~~when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.~~
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

## Possible improvements

—

## Comments

1. Commits

IMO the PR should only have two commits:
- first add yourself to the maintainers list in a commit
- then init the package in a separate commit

2. Build warning

There is the following warning in the build logs, not sure if it’s bad:
```
[   +8 ms] Package libass was not found in the pkg-config search path.
[   +1 ms] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
