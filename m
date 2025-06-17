From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Tue, 17 Jun 2025 18:22:39 +0000
Message-ID: <402480.rc2152899413@nixpkgs.nixlore.dev>
In-Reply-To: <402480.rc2152529416@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev> <402480.rc2152529416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#discussion_r2152899413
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

Okay, well then I will leave it up to @Saterfield990.

The reason I was hesitant is because there doesn't seem to be much precedent for named versions under by-name from what I saw at a glance.

But anyway, once all three are consistent whichever way, we should be able to merge.
