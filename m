From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Tue, 10 Dec 2024 10:23:29 +0000
Message-ID: <345554.rc1877804652@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1877800570@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1877800570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1877804652
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfatfs/default.nix b/pkgs/development/python-modules/pyfatfs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  meta = {
> +    description = "Python based FAT12/FAT16/FAT32 implementation with VFAT support";
> +    homepage = "https://github.com/nathanhi/pyfatfs";
> +    license = lib.licenses.mit;
> +    platform = lib.platforms.all;

yep,sorry for the typo
