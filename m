From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxscout: init at 0.8.2
Date: Sat, 03 May 2025 23:11:58 +0000
Message-ID: <403921.r2813316404@nixpkgs.nixlore.dev>
In-Reply-To: <403921@nixpkgs.nixlore.dev>
References: <403921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403921#pullrequestreview-2813316404
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [ ] ~~build time only dependencies are declared in `nativeBuildInputs`~~
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [ ] ~~when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.~~
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

## Possible improvements

See suggested changes

## Comments

As per what @zeshi09 said, I built the binary successfully and can see the [requested JS files](https://github.com/francisconeves97/jxscout/blob/v0.6.0/Makefile#L11-L12) in upstream repository. Hence, JS should not be needed to build the program.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jxscout
