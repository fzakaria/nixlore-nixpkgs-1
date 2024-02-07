From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Wed, 07 Feb 2024 07:50:48 +0000
Message-ID: <273241.rc1481022034@nixpkgs.nixlore.dev>
In-Reply-To: <273241.patch.8239b414cffc@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev> <273241.patch.8239b414cffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#discussion_r1481022034
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  options.virtualisation.sysbox = {
> +    enable =
> +      mkOption {
> +        type = types.bool;
> +        default = false;
> +        description =
> +          lib.mdDoc ''

`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
