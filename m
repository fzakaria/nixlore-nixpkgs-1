From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Mon, 01 Jan 2024 13:28:10 +0000
Message-ID: <277966.rc1439028306@nixpkgs.nixlore.dev>
In-Reply-To: <277966.rc1438943417@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.rc1438943417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1439028306
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    chmod +x configure
> +  '';
> +
> +  buildInputs = [ perl538Packages.LocaleGettext ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    if stdenv.hostPlatform.isi686 && stdenv.hostPlatform.isx86_64

I studied and fixed
