From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smag: init at 0.7.0
Date: Sun, 11 Feb 2024 16:52:43 +0000
Message-ID: <279190.c1937807110@nixpkgs.nixlore.dev>
In-Reply-To: <279190@nixpkgs.nixlore.dev>
References: <279190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279190#issuecomment-1937807110
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set (defaults)
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs` _(not touched)_
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`. _(not overwritten)_
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed _(no patches)_
- [x] patches that are remotely available are fetched rather than vendored _(no patches)_

##### Possible improvements

##### Comments
