From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Wed, 24 Jul 2024 15:45:14 +0000
Message-ID: <303758.rc1690050715@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1690050715
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +      -DINCLUDEDIR=$out/include \
> +      -DGMP_DIR=$out/share \
> +      -DGVMD_MAN_DIR=$out/share \
> +      -DDATADIR=$out/share \
> +      -DGVM_SYSCONF_DIR=$out/etc/gvm \
> +      -DGVM_DATA_DIR=$out/share/gvm \
> +      -DGVM_STATE_DIR=$out/var/lib/gvm \
> +      -DGVMD_STATE_DIR=$out/var/lib/gvm/gvmd \

```suggestion
      -DGVMD_STATE_DIR=$out/var/lib/gvm/gvmd \
```
State in the nix store?
