From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 00:48:03 +0000
Message-ID: <266635.r1763692397@nixpkgs.nixlore.dev>
In-Reply-To: <266635@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#pullrequestreview-1763692397
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266635` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- dnf4 (python311Packages.dnf4)
- dnf4.man (python311Packages.dnf4.man)
- libcomps
- libcomps.dev
- libcomps.py (python311Packages.libcomps ,python311Packages.libcomps.dev ,python311Packages.libcomps.py)
- libdnf
- libdnf.dev
- libdnf.py (python311Packages.libdnf ,python311Packages.libdnf.dev ,python311Packages.libdnf.py)
- microdnf
- python310Packages.dnf4
- python310Packages.dnf4.man
- python310Packages.libcomps (python310Packages.libcomps.dev ,python310Packages.libcomps.py)
- python310Packages.libdnf (python310Packages.libdnf.dev ,python310Packages.libdnf.py)

---

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on ARCHITECTURE
- [x] executables tested on ARCHITECTURE
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

---

I see sphinx is included, but not html docs are produced. Is sphinx strictly neccesary?

Aside from my general desire to get rid of sphinx from the build closure, this mostly LGTM. If sphinx is to be kept, please move it to the nativeBuildInputs
