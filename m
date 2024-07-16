From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: disable pamSupport on darwin
Date: Tue, 16 Jul 2024 18:13:16 +0000
Message-ID: <327705.rc1679845299@nixpkgs.nixlore.dev>
In-Reply-To: <327705.patch.2802d73beeb2@nixpkgs.nixlore.dev>
References: <327705@nixpkgs.nixlore.dev> <327705.patch.2802d73beeb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327705#discussion_r1679845299
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -47,7 +48,7 @@ in buildGoModule rec {
>      hash = "sha256-s7su3gMdXv2sT1uYYtx29n7QDvmPU9QB3QR6ctOlE58=";
>    };
>  
> -  vendorHash = "sha256-nzhjIfQMzSf1nuBMTIe0xn+NMDFbDZ9jRHu8Nwzmp4w=";
> +  vendorHash = "sha256-1BSI58x+kTUN48zDcZcwzpMkL1TkGQkqrhHxxm1SN4k=";

what happened with the hash, are these unstable?
