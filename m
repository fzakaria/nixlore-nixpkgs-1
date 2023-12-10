From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: Add required stream_compress packages
Date: Sun, 10 Dec 2023 16:38:34 +0000
Message-ID: <272646.rc1421780774@nixpkgs.nixlore.dev>
In-Reply-To: <272646.rc1420437488@nixpkgs.nixlore.dev>
References: <272646@nixpkgs.nixlore.dev> <272646.rc1420437488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272646#discussion_r1421780774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -84,6 +87,18 @@ let
> [...]
> +    bzip2 = pkgs.bzip2;
> +    pbzip2 = pkgs.pbzip2;
> +    bzip3 = pkgs.bzip3;
> +    xz = pkgs.xz;
> +    lzo = pkgs.lzo;
> +    lz4 = pkgs.lz4;
> +    zstd = pkgs.zstd;
> +  };

Nice, then we can ignore my comment.
