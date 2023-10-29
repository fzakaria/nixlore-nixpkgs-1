From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarectl: init at 0.80.0
Date: Sun, 29 Oct 2023 20:01:54 +0000
Message-ID: <264090.r1703028842@nixpkgs.nixlore.dev>
In-Reply-To: <264090@nixpkgs.nixlore.dev>
References: <264090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264090#pullrequestreview-1703028842
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested binary, looks good!

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] <del>`meta.platforms` is set</del> (not relevant since go sets `platforms.all` by default and upstream doesn't seem to specify platform restrictions)
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

Result of `nixpkgs-review pr 264090` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- flarectl

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
