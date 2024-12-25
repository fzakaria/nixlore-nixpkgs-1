From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 20:44:09 +0000
Message-ID: <368048.rc1897472322@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2522659028@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2522659028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897472322
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +      homepage = "https://tabby.sh";
> +      license = lib.licenses.mit;
> +      mainProgram = "tabby";
> +      maintainers = with lib.maintainers; [ geodic ];
> +      platforms = [
> +        "x86_64-linux"
> +        "aarch64-linux"
> +      ];

Leave it general unless there's specific reasons against it
```suggestion
      platforms = lib.platforms.linux;
```
