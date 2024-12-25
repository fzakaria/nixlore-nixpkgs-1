From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 03:22:32 +0000
Message-ID: <368048.rc1897071780@nixpkgs.nixlore.dev>
In-Reply-To: <368048.rc1897063649@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.rc1897063649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897071780
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "A terminal for a more modern age";
> +      homepage = "https://tabby.sh";
> +      license = licenses.mit;
> +      mainProgram = "tabby";
> +      maintainers = with maintainers; [ geodic ];
> +      platforms = [ "x86_64-linux" ];

You can actually test aarch64-linux by adding it to `boot.binfmt.emulatedSystems` in your system config, and then build with `nix build --system aarch64-linux`. Can't help with Darwin though, since I don't have a Mac either
