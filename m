From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Wed, 24 Jul 2024 17:04:23 +0000
Message-ID: <303758.rc1690157066@nixpkgs.nixlore.dev>
In-Reply-To: <303758.rc1690049565@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.rc1690049565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1690157066
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +      -DBINDIR=$out/bin \
> +      -DSBINDIR=$out/sbin \
> +      -DLIBDIR=$out/lib \
> +      -DLOCALSTATEDIR=$out/var \
> +      -DINCLUDEDIR=$out/include \
> +      -DGMP_DIR=$out/share \
> +      -DGVMD_MAN_DIR=$out/share \
> +      -DDATADIR=$out/share \

without it result to https://termbin.com/bdhv
