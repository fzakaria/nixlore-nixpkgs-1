From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] contour: 0.5.1.7247 -> 0.6.1.7494
Date: Mon, 28 Apr 2025 05:37:51 +0000
Message-ID: <400200.rc2062917988@nixpkgs.nixlore.dev>
In-Reply-To: <400200.patch.b6b6f025c9f6@nixpkgs.nixlore.dev>
References: <400200@nixpkgs.nixlore.dev> <400200.patch.b6b6f025c9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400200#discussion_r2062917988
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
> @@ -26,15 +26,37 @@
> [...]
> +
> +    meta = {
> +      description = "C++ static reflection support library";
> +      homepage = "https://github.com/contour-terminal/reflection-cpp";
> +      license = lib.licenses.asl20;
> +      platforms = lib.platforms.unix;
> +    };
> +  });

How about adding this as a derivation in `pkgs/by-name` instead?
