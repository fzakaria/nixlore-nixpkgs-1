From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula-sans: init at 1.010
Date: Mon, 21 Apr 2025 22:26:39 +0000
Message-ID: <397471.rc2053063152@nixpkgs.nixlore.dev>
In-Reply-To: <397471.rc2036100955@nixpkgs.nixlore.dev>
References: <397471@nixpkgs.nixlore.dev> <397471.rc2036100955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397471#discussion_r2053063152
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebula-sans/package.nix b/pkgs/by-name/ne/nebula-sans/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/share/fonts/truetype
> +    mv TTF/*.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A versatile, modern, humanist sans-serif with a neutral aesthetic, designed for legibility in both digital and print applications.";

The squashed commit I pushed with fixes applied does include that fix, though: https://github.com/NixOS/nixpkgs/commit/6cb2bb4ac1bd0c489ab17b6221db62b3c53b7ac6
