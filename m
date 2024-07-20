From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsad: init at 22.10.0
Date: Sat, 20 Jul 2024 22:03:01 +0000
Message-ID: <319034.rc1685542492@nixpkgs.nixlore.dev>
In-Reply-To: <319034.patch.c2988fb3ad01@nixpkgs.nixlore.dev>
References: <319034@nixpkgs.nixlore.dev> <319034.patch.c2988fb3ad01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319034#discussion_r1685542492
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsad/package.nix b/pkgs/by-name/gs/gsad/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    cp -R $src2/* $out/gsad
> +  '';
> +
> +  cmakeFlags = [
> +    "-DSYSCONFDIR=etc"
> +  ];
> +
> +  configurePhase = ''

hooks are missing
