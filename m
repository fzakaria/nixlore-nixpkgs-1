From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Fri, 26 Jul 2024 14:41:35 +0000
Message-ID: <303758.rc1693199078@nixpkgs.nixlore.dev>
In-Reply-To: <303758.rc1690051255@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.rc1690051255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1693199078
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +      -DGVMD_MAN_DIR=$out/share \
> +      -DDATADIR=$out/share \
> +      -DGVM_SYSCONF_DIR=$out/etc/gvm \
> +      -DGVM_DATA_DIR=$out/share/gvm \
> +      -DGVM_STATE_DIR=$out/var/lib/gvm \
> +      -DGVMD_STATE_DIR=$out/var/lib/gvm/gvmd \
> +      -DGVM_LIB_INSTALL_DIR=$out/lib \
> +      -DGVMD_RUN_DIR=$out/run/gvmd \

What is this?
