From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Tue, 18 Feb 2025 13:48:30 +0000
Message-ID: <378226.rc1959785954@nixpkgs.nixlore.dev>
In-Reply-To: <378226.rc1959720950@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev> <378226.rc1959720950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#discussion_r1959785954
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3117,7 +3117,7 @@ with pkgs;
>    };
>  
>    rocmPackages = rocmPackages_6;
> -  rocmPackages_5 = recurseIntoAttrs (callPackage ../development/rocm-modules/5 { });
> +  rocmPackages_5 = throw "ROCm 5 has been removed";

Ok, I did this now and it seems to make nix angry about a bunch of stuff that still depends on ROCm 5, which will take me some more time to look into.

Thanks for the hint!
