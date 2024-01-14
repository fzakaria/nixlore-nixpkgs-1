From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hareThirdParty.hare-png: init at unstable-2023-09-09
Date: Sun, 14 Jan 2024 18:03:19 +0000
Message-ID: <272001.c1891020007@nixpkgs.nixlore.dev>
In-Reply-To: <272001@nixpkgs.nixlore.dev>
References: <272001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272001#issuecomment-1891020007
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 272001` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hareThirdParty.hare-png

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
	- N/A: Package has no executables
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
	- N/A: No phase is overridden
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
	- N/A: No patches are applied
- [ ] patches that are remotely available are fetched rather than vendored
	- N/A: No patches are applied
