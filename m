From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Thu, 26 Oct 2023 00:41:38 +0000
Message-ID: <262915.r1698540011@nixpkgs.nixlore.dev>
In-Reply-To: <262915@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#pullrequestreview-1698540011
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

# package

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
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

# module

- [x] module path fits the guidelines
- [ ] module tests succeed on x86_64-linux
    - there is none, and it is not simple to make
- [x] options have appropriate types
- [x] options have default
- [x] options have example 
    - where `default` is not sufficient
- [x] options have descriptions
- [x] No unneeded package is added to environment.systemPackages
- [x] meta.maintainers is set
- [x] module documentation is declared in meta.doc

LGTM, waiting for ofborg
EDIT: posted on matrix

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
