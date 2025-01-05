From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.librem-ec-acpi: init
Date: Sun, 05 Jan 2025 22:20:05 +0000
Message-ID: <352070.r2530972044@nixpkgs.nixlore.dev>
In-Reply-To: <352070@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070#pullrequestreview-2530972044
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Picked a random PR to review. Overall looks good, although I think there's a couple of easy-to-fix changes needed to get this over the line.

### New maintainer

- [x] No GPG key, or GPG key is used to sign the commit(s)
- [x] GitHub account name and ID number match

### New package

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux *(kernel module so nothing to test)*
- [x] `meta.description` is set and fits guidelines
- [ ] `meta.license` fits upstream license *(see review comment)*
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed *(see review comment)*
- [x] patches that are remotely available are fetched rather than vendored
