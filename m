From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Wed, 06 Nov 2024 20:48:51 +0000
Message-ID: <348149.rc1831690374@nixpkgs.nixlore.dev>
In-Reply-To: <348149.rc1802130242@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.rc1802130242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1831690374
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-ZFksGwKlXkz6XTs2QdalGB0hR16HfB69XQOFWI9X/KY=";
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.CYPRESS_INSTALL_BINARY = "0";
> +
> +  patches = [

We seem to be missing this comment still?
