From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Thu, 17 Apr 2025 19:55:56 +0000
Message-ID: <394610.rc2049556732@nixpkgs.nixlore.dev>
In-Reply-To: <394610.r2776764202@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev> <394610.r2776764202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#discussion_r2049556732
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1004,6 +1004,36 @@ with pkgs;
>      ];
>    } ../build-support/setup-hooks/validate-pkg-config.sh;
>  
> +  autoPatchPcHook =

nit: `autoPatchPcHook` might not be very descriptive, `autoPatchPkgConfigHook` might be easier to understand when looking at any package that would use this
