From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdpmake: init at 1.4.1
Date: Sun, 31 Dec 2023 02:08:25 +0000
Message-ID: <276732.c1872649427@nixpkgs.nixlore.dev>
In-Reply-To: <276732@nixpkgs.nixlore.dev>
References: <276732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276732#issuecomment-1872649427
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 276732` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pdpmake

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [ ] `meta.license` fits upstream license
	- [Upstream](https://github.com/rmyorston/pdpmake/blob/d5214d453662c484378dd7254520c2fb27571057/LICENSE) uses the [Unlicense](https://spdx.org/licenses/Unlicense.html)
- [ ] `meta.platforms` is set
	- Set `meta.platforms = lib.platforms.all` while maintaining the already set
	  `meta.badPlatforms` --- see [here](https://nixos.org/manual/nixpkgs/stable/#var-meta-badPlatforms)
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
	- N/A: No phase is overridden
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
	- N/A: No patch is applied
- [ ] patches that are remotely available are fetched rather than vendored
	- N/A: No patch is applied

# Possible improvements

1. Your addition to the maintainers list should go on a separate commit before
   adding the package. Split the commit into two.
1. Change the license from `publicDomain` to `unlicense`.
1. Set `meta.platforms` to `platforms.all`.

Good job on your first contribution!, @eownerdead.
