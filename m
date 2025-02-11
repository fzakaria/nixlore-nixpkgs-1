From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-{unwrapped,desktop}: 4.2.3 -> 4.3.0
Date: Tue, 11 Feb 2025 19:14:08 +0000
Message-ID: <381087.rc1951452511@nixpkgs.nixlore.dev>
In-Reply-To: <381087.patch.7b58efdeb98c@nixpkgs.nixlore.dev>
References: <381087@nixpkgs.nixlore.dev> <381087.patch.7b58efdeb98c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381087#discussion_r1951452511
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
> @@ -14,26 +13,30 @@
> [...]
>    webkitgtk_4_0,
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cinny-desktop";
>    # We have to be using the same version as cinny-web or this isn't going to work.
> -  version = "4.2.3";
> +  version = "4.3.0";

Update to [v4.3.1](https://github.com/cinnyapp/cinny-desktop/releases/tag/v4.3.1)
