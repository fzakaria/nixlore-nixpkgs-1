From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Tue, 18 Feb 2025 13:33:39 +0000
Message-ID: <378226.rc1959758017@nixpkgs.nixlore.dev>
In-Reply-To: <378226.rc1959720950@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev> <378226.rc1959720950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#discussion_r1959758017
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

I was not aware of that file, if you say so I will move it there.
