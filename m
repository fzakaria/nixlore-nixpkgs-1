From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8168: 8.053.00 -> 8.055.00
Date: Fri, 27 Jun 2025 20:58:56 +0000
Message-ID: <361629.rc2172866639@nixpkgs.nixlore.dev>
In-Reply-To: <361629.patch.9f1b57d841bb@nixpkgs.nixlore.dev>
References: <361629@nixpkgs.nixlore.dev> <361629.patch.9f1b57d841bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361629#discussion_r2172866639
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
> @@ -13,18 +13,18 @@ in
> [...]
> +  version = "8.055.00";
>  
>    # This is a mirror. The original website[1] doesn't allow non-interactive
>    # downloads, instead emailing you a download link.
>    # [1] https://www.realtek.com/Download/List?cate_id=584
> -  # I've verified manually (`diff -r`) that the source code for version 8.053.00
> +  # I've verified manually (`diff -r`) that the source code for version 8.055.00
>    # is the same as the one available on the realtek website.

I adjusted `broken`.

But, I did not confirm the source matches, so won't merge.
