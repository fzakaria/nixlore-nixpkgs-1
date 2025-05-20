From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula-sans: init at 1.010
Date: Tue, 20 May 2025 14:32:39 +0000
Message-ID: <397471.rc2098141949@nixpkgs.nixlore.dev>
In-Reply-To: <397471.rc2098131929@nixpkgs.nixlore.dev>
References: <397471@nixpkgs.nixlore.dev> <397471.rc2098131929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397471#discussion_r2098141949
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
> +  meta = {
> +    description = "Versatile, modern, humanist sans-serif with a neutral aesthetic, designed for legibility in both digital and print applications.";

Thanks @Prince213, I've fixed that up!
