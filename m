From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanobench: init at 4.3.11
Date: Thu, 16 Jan 2025 18:36:44 +0000
Message-ID: <374269.c2596441825@nixpkgs.nixlore.dev>
In-Reply-To: <374269@nixpkgs.nixlore.dev>
References: <374269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374269#issuecomment-2596441825
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374269`
### Reviewed points

  :white_check_mark: 16 | :red_circle: 0
- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
  - We need to set a maintainer. (DONE)
- [x] `meta.mainProgram` is set, if applicable.
  - It is a library, no main program.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden, it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

#### Additional comments
Note that the project CMake installs the static library in `.../lib/nanobench/nanobench.a` instead of the standard `.../lib/nanobench.a`. It might be worth thinking about whether we should move the resulting static library from the subfolder one level up. Or we could pull in patches from the upstream PR https://github.com/martinus/nanobench/pull/98 as well.
