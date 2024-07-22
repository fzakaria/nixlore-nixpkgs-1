From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 22:35:06 +0000
Message-ID: <329005.rc1687208431@nixpkgs.nixlore.dev>
In-Reply-To: <329005.rc1685882528@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev> <329005.rc1685882528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1687208431
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -29,7 +29,9 @@ in
>  
>    el-easydraw = callPackage ./manual-packages/el-easydraw { };
>  
> -  elisp-ffi = callPackage ./manual-packages/elisp-ffi { };
> +  elisp-ffi = callPackage ./manual-packages/elisp-ffi {
> +    inherit (pkgs) libffi pkg-config;
> +  };

https://github.com/NixOS/nixpkgs/pull/329249
