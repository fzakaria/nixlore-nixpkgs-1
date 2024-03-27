From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: init at 0.22
Date: Wed, 27 Mar 2024 07:54:45 +0000
Message-ID: <289359.c2022150562@nixpkgs.nixlore.dev>
In-Reply-To: <289359@nixpkgs.nixlore.dev>
References: <289359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289359#issuecomment-2022150562
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on ARCHITECTURE
- [X] executables tested on ARCHITECTURE
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- ~~[ ] `meta.platforms` is set~~ (python: not applicable?)
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] the list of `phases` is not overridden
- ~~[ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.~~ ***not applicable***
- ~~[ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~ ***not applicable***
- ~~[ ] patches that are remotely available are fetched rather than vendored~~ ***not applicable***

##### Possible improvements


##### Comments

Looks good to me
