From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qadwaitadecorations: init at 0.1.3
Date: Sat, 25 Nov 2023 15:23:57 +0000
Message-ID: <264774.c1826357042@nixpkgs.nixlore.dev>
In-Reply-To: <264774@nixpkgs.nixlore.dev>
References: <264774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264774#issuecomment-1826357042
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 264774` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- qadwaitadecorations
- qadwaitadecorations-qt6

- [ ] package path fits guidelines
  * `by-name` + an entry in `all-packages.nix` doesn't strike me as sound, please either move it out of `by-name`, or do the qt5/qt6 logic inside the package and add an override for _one_ of them in all-packages.nix
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

---

Seems to run fine. With:
![image](https://github.com/NixOS/nixpkgs/assets/140964/088e0e8c-ff8f-4233-9da3-53d60dc4dee0)

Without:
![image](https://github.com/NixOS/nixpkgs/assets/140964/bb2eea14-e38c-4a11-b98b-b0250622cfa2)
