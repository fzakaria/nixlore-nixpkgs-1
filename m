From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: init at 0.4.0
Date: Fri, 07 Jun 2024 19:23:23 +0000
Message-ID: <318068.rc1631607338@nixpkgs.nixlore.dev>
In-Reply-To: <318068.rc1631604423@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev> <318068.rc1631604423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068#discussion_r1631607338
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    # packageJSON = ./package.json;
> +    postBuild = ''
> +      cp -r dist/ $out
> +    '';
> +  };
> +in
> +rustPlatform.buildRustPackage rec {

because i've referred to `meta.description` in:
https://github.com/NixOS/nixpkgs/pull/318068/files#diff-6bf7fa407f2247d7cc22d3d04be98921b759885fe3021e2bf5ead3abbf75aa5eR85

which is declared in the same (block)
