From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kernel: Module inclusion improvements
Date: Mon, 24 Mar 2025 00:11:50 +0000
Message-ID: <375975.rc2009308503@nixpkgs.nixlore.dev>
In-Reply-To: <375975.rc2009206787@nixpkgs.nixlore.dev>
References: <375975@nixpkgs.nixlore.dev> <375975.rc2009206787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375975#discussion_r2009308503
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -8,6 +8,14 @@ let
> [...]
>  
> +  modulesTypeDesc = ''
> +    This can either be a list of modules, or an attrset. In an
> +    attrset, names that are set to `true` represent modules that will
> +    be included. Note that setting these names to `false` does not
> +    prevent the module from being loaded. For that, use
> +    {option}`boot.blacklistedKernelModules`.
> +  '';

I don't understand. That isn't what these options do.
