From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.minired: mark as broken
Date: Wed, 05 Mar 2025 19:12:11 +0000
Message-ID: <386806.rc1982047643@nixpkgs.nixlore.dev>
In-Reply-To: <386806.rc1981306849@nixpkgs.nixlore.dev>
References: <386806@nixpkgs.nixlore.dev> <386806.rc1981306849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386806#discussion_r1982047643
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -985,6 +985,7 @@ let
>      "HiveR"
>  
>      # Impure network access during build
> +    "minired" # is also marked as deprecated on CRAN

done
