From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 6.1.0 -> 6.1.1
Date: Sun, 09 Feb 2025 16:03:32 +0000
Message-ID: <380594.rc1948139848@nixpkgs.nixlore.dev>
In-Reply-To: <380594.rc1948069296@nixpkgs.nixlore.dev>
References: <380594@nixpkgs.nixlore.dev> <380594.rc1948069296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380594#discussion_r1948139848
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
> @@ -93,6 +94,8 @@ rustPlatform.buildRustPackage rec {
>        --add-needed ${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

This is something I as a beginner also recently stumbled upon. It is not clear at all, what is the difference between adding the script and not adding it.
