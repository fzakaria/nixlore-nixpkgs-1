From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rotki: init at 1.31.2
Date: Sat, 27 Jan 2024 18:55:41 +0000
Message-ID: <281781.rc1468568581@nixpkgs.nixlore.dev>
In-Reply-To: <281781.rc1468543801@nixpkgs.nixlore.dev>
References: <281781@nixpkgs.nixlore.dev> <281781.rc1468543801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281781#discussion_r1468568581
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rotki/package.nix b/pkgs/by-name/ro/rotki/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    sourceRoot = ".";
> +
> +    installPhase = ''
> +      mkdir -p $out/Applications
> +      cp -r *.app $out/Applications
> +    '';
> +}

Can agree
