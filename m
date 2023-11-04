From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcman: init at 0.3.0
Date: Sat, 04 Nov 2023 06:13:40 +0000
Message-ID: <265394.rc1382341591@nixpkgs.nixlore.dev>
In-Reply-To: <265394.patch.af133f6840e4@nixpkgs.nixlore.dev>
References: <265394@nixpkgs.nixlore.dev> <265394.patch.af133f6840e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265394#discussion_r1382341591
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcman/package.nix b/pkgs/by-name/mc/mcman/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  meta = with lib; {
> +    description = "Powerful Minecraft Server Manager CLI. Easily install jars (server, plugins & mods) and write config files. Docker and git support included";
> +    homepage = "https://github.com/ParadigmMC/mcman";
> +    license = licenses.gpl3;

deprecated identifier, please use gpl3Only or gpl3Plus as per upstream
