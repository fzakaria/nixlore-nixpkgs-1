From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 10 Jul 2025 13:25:49 +0000
Message-ID: <352502.rc2197733341@nixpkgs.nixlore.dev>
In-Reply-To: <352502.rc1898898647@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev> <352502.rc1898898647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#discussion_r2197733341
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/transmission_4-bin/package.nix b/pkgs/by-name/tr/transmission_4-bin/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta =
> +    transmission_4.meta
> +    // (with lib; {
> +      maintainers = with maintainers; [ fbettag ];
> +      platforms = platforms.darwin;
> +      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

@fbettag bump
