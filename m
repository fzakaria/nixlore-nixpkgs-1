From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tbb_2021: 2021.11.0 -> 2021.13.0; shorten name; move to by-name
Date: Mon, 16 Jun 2025 15:55:06 +0000
Message-ID: <402508.rc2150350668@nixpkgs.nixlore.dev>
In-Reply-To: <402508.rc2150222685@nixpkgs.nixlore.dev>
References: <402508@nixpkgs.nixlore.dev> <402508.rc2150222685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402508#discussion_r2150350668
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -34,29 +34,12 @@ stdenv.mkDerivation rec {
> [...]
> -      url = "https://patch-diff.githubusercontent.com/raw/oneapi-src/oneTBB/pull/1361.patch";
> -      hash = "sha256-jVa4HQetZv0vImdv549MyTy6/8t9dy8m6YAmjPGNQ18=";
> -    })
> -    (fetchpatch {
> -      name = "fix-tbb-mingw-link.patch";
> -      url = "https://patch-diff.githubusercontent.com/raw/oneapi-src/oneTBB/pull/1193.patch";
> -      hash = "sha256-ZQbwUmuIZoGVBof8QNR3V8vU385e2X7EvU3+Fbj4+M8=";
> -    })

I just tried building this locally for MinGW and it seems to work without these patches. Also looking upstream it appears they have been applied. So I think it's safe to keep these removed after all.
