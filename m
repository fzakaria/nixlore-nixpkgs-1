From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 15:34:09 +0000
Message-ID: <336983.rc1742279182@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742279182
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/dm-verity.nix b/nixos/modules/system/boot/systemd/dm-verity.nix
> @@ -0,0 +1,57 @@
> [...]
> +        '';
> +      }
> +    ];
> +
> +    boot.initrd = {
> +      availableKernelModules = [
> +        "dm_mod"
> +        "dm_verity"

Relevant documentation: https://docs.kernel.org/admin-guide/device-mapper/verity.html

That then links over to https://gitlab.com/cryptsetup/cryptsetup/-/wikis/DMVerity.

I might land all these documentation links in this file.
