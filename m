From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpspeeder: init at 20230206.0
Date: Wed, 26 Feb 2025 16:54:03 +0000
Message-ID: <385260.c2685641305@nixpkgs.nixlore.dev>
In-Reply-To: <385260@nixpkgs.nixlore.dev>
References: <385260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385260#issuecomment-2685641305
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on Linux x86_64
- [x] executables tested on Linux x86_64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall`
and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch
wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

##### Possible improvements

##### Comments
