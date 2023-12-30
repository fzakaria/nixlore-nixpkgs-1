From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verdict: init at 1.4.2
Date: Sat, 30 Dec 2023 22:38:04 +0000
Message-ID: <277172.c1872619392@nixpkgs.nixlore.dev>
In-Reply-To: <277172@nixpkgs.nixlore.dev>
References: <277172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277172#issuecomment-1872619392
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 277172` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- verdict

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
	- N/A: Package is a library with no binaries besides ~`.so`~ `.a` files
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
	- N/A: No phase is overwritten
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
	- N/A: No patch is applied
- [ ] patches that are remotely available are fetched rather than vendored
	- N/A: No patch is applied

# Possible improvements

1. Just a minor nitpick: There's no need to use `refs/tags/${finalAttrs.version}`; just `finalAttrs.version` would be enough.
