From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Mon, 09 Dec 2024 22:13:29 +0000
Message-ID: <345554.rc1876836938@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.90b1a0b35395@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.90b1a0b35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1876836938
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfatfs/default.nix b/pkgs/development/python-modules/pyfatfs/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  meta = {
> +    description = "Python based FAT12/FAT16/FAT32 implementation with VFAT support";
> +    homepage = "https://github.com/nathanhi/pyfatfs";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ vlaci ];

Missing platform
