From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Sun, 08 Dec 2024 21:17:16 +0000
Message-ID: <362297.rc1875048577@nixpkgs.nixlore.dev>
In-Reply-To: <362297.rc1874054365@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev> <362297.rc1874054365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#discussion_r1875048577
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yao-pkg/package.nix b/pkgs/by-name/ya/yao-pkg/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    "--frozen-lockfile"
> +    "--ignore-platform"
> +    "--ignore-scripts"
> +    "--no-progress"
> +    "--offline"
> +    "--prefer-offline"
> +    "--production"
> +    "--yarn-offline-mirror"

You should try removing some of them and see if they still work :)
