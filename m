From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Wed, 18 Jun 2025 13:17:06 +0000
Message-ID: <402480.rc2154586180@nixpkgs.nixlore.dev>
In-Reply-To: <402480.rc2152529416@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev> <402480.rc2152529416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#discussion_r2154586180
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6109,7 +6109,6 @@ with pkgs;
>  
>    tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
>    tbb_2021_11 = callPackage ../development/libraries/tbb { };
> -  tbb_2022_0 = callPackage ../development/libraries/tbb/2022_0.nix { };

You'd have to ask the other maintainers since I only recently added myself. But I agree it would probably be better to have isolated the affected packages and pinned specific tbb versions locally like that.
