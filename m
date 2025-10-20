From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Mon, 20 Oct 2025 04:59:41 +0000
Message-ID: <346413.rc2443817203@nixpkgs.nixlore.dev>
In-Reply-To: <346413.patch.b5ed246500ca@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev> <346413.patch.b5ed246500ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413#discussion_r2443817203
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/bitcraze.nix b/nixos/modules/hardware/bitcraze.nix
> @@ -0,0 +1,32 @@
> [...]
> +  options.hardware.bitcraze = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Bitcraze Crazyflie udev rules and ensure 'plugdev' group exists.
> +                This is a prerequisite to using Bitcraze Crazyflie devices without being root, since Bitcraze Crazyflie USB descriptors will be owned by plugdev through udev.
> +      '';

```suggestion
      description = ''
        Whether to install Bitcraze Crazyflie udev rules and ensure `plugdev` group exists.
        
        This is a prerequisite to using Bitcraze Crazyflie devices without being root, since Bitcraze Crazyflie USB descriptors will be owned by `plugdev` through udev.
      '';
```
