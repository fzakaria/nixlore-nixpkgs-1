From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: enable flakes when using nixos-generate-config --flake
Date: Sat, 05 Jul 2025 14:59:45 +0000
Message-ID: <422717.rc2187351578@nixpkgs.nixlore.dev>
In-Reply-To: <422717.rc2187349545@nixpkgs.nixlore.dev>
References: <422717@nixpkgs.nixlore.dev> <422717.rc2187349545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422717#discussion_r2187351578
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
> @@ -43,10 +43,20 @@
>          "grep 'services\\.desktopManager\\.gnome\\.enable = true;' /etc/nixos/configuration.nix"
>      )
>  
> +      # Ensure flakes are not enabled by default.
> +      machine.fail(

Thanks for catching
