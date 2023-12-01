From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Fri, 01 Dec 2023 01:40:41 +0000
Message-ID: <271222.rc1411503980@nixpkgs.nixlore.dev>
In-Reply-To: <271222.patch.46bb06731e27@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.patch.46bb06731e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1411503980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -37,7 +40,7 @@
>    modDirVersion ? null
>  
>  , # An attribute set whose attributes express the availability of
> -  # certain features in this kernel.  E.g. `{iwlwifi = true;}'
> +  # certain features in this kernel.  E.g. `{ia32Emulation = true;}'

Seems unrelated?
