From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Tue, 18 Feb 2025 13:11:18 +0000
Message-ID: <378226.rc1959720950@nixpkgs.nixlore.dev>
In-Reply-To: <378226.patch.3a0ebd989e8f@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev> <378226.patch.3a0ebd989e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#discussion_r1959720950
X-GitHub-Login: donovanglover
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

Shouldn't this be in `aliases.nix` instead?
