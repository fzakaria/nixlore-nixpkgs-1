From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxclocker: init at 1.4.0
Date: Wed, 13 Dec 2023 20:47:46 +0000
Message-ID: <273219.rc1425868360@nixpkgs.nixlore.dev>
In-Reply-To: <273219.patch.60cb6ee94f9a@nixpkgs.nixlore.dev>
References: <273219@nixpkgs.nixlore.dev> <273219.patch.60cb6ee94f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273219#discussion_r1425868360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tuxclocker.nix b/nixos/modules/services/misc/tuxclocker.nix
> @@ -0,0 +1,72 @@
> [...]
> +    enabledNVIDIADevices = mkOption {
> +      type = (types.listOf types.int);
> +      default = [ ];
> +      example = [ 0 1 ];
> +      description = lib.mdDoc (''
> +        Enable NVIDIA GPU controls for a device by index.
> +        Sets the `Coolbits` Xorg option to enable all TuxClocker controls.
> +      '');

```suggestion
      description = lib.mdDoc ''
        Enable NVIDIA GPU controls for a device by index.
        Sets the `Coolbits` Xorg option to enable all TuxClocker controls.
      '';
```
