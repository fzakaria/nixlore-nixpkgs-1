From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjj: init at 0.3.1
Date: Tue, 20 Aug 2024 17:36:25 +0000
Message-ID: <335980.c2299395576@nixpkgs.nixlore.dev>
In-Reply-To: <335980@nixpkgs.nixlore.dev>
References: <335980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335980#issuecomment-2299395576
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### [Reviewed points](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages)

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set (automatically by `buildRustPackage`)
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
