From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 01 Mar 2025 19:45:51 +0000
Message-ID: <384728.rc1976480880@nixpkgs.nixlore.dev>
In-Reply-To: <384728.r2652568000@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.r2652568000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r1976480880
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash-sdk/package.nix b/pkgs/by-name/xa/xash-sdk/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  dontAddPrefix = true;
> +
> +  wafConfigureFlags = [ "-T release" ] ++ lib.optionals stdenv.buildPlatform.is64bit [ "-8" ];
> +
> +  wafInstallFlags = [ "--destdir=${placeholder "out"}" ];
> +
> +  meta = with lib; {

remove with lib;
