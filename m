From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi-qr: init at 2023-09-30
Date: Fri, 10 Nov 2023 15:44:01 +0000
Message-ID: <266102.r1725057429@nixpkgs.nixlore.dev>
In-Reply-To: <266102@nixpkgs.nixlore.dev>
References: <266102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266102#pullrequestreview-1725057429
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

# Reviewed points

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [X] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [X] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] `installPhase` is overridden and it starts with `runHook preInstall` and ends with `runHook postInstall`.

# nixpkgs-review

`nixpkgs-review rev HEAD` output:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- wifi-qr
- wifi-qr.man

Reviewed-by: onemoresuza <onemoresuza@users.noreply.github.com>
