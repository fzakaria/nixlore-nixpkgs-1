From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 23:02:20 +0000
Message-ID: <413255.rc2122305608@nixpkgs.nixlore.dev>
In-Reply-To: <413255.rc2121497290@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.rc2121497290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2122305608
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,19 +11,98 @@
> [...]
> +      xorg.libXrender.dev
> +      xorg.xorgproto
> +    ];
> +    ignoreCollisions = true;
> +    pathsToLink = [
> +      "/include"
> +      "/lib"
> +    ];

Works like a charm, thanks!
