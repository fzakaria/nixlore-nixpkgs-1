From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: add option `hardware.enableAllHardware`
Date: Thu, 12 Dec 2024 09:04:30 +0000
Message-ID: <364479.rc1881661473@nixpkgs.nixlore.dev>
In-Reply-To: <364479.patch.4e77d446f77d@nixpkgs.nixlore.dev>
References: <364479@nixpkgs.nixlore.dev> <364479.patch.4e77d446f77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364479#discussion_r1881661473
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
> @@ -0,0 +1,175 @@
> [...]
> +        # Misc "weak" dependencies
> +        "analogix-dp"
> +        "analogix-anx6345" # For DP or eDP (e.g. integrated display)
> +      ]
> +    );
> +
> +    # Include lots of firmware.
> +    hardware.enableRedistributableFirmware = config.hardware.enableAllHardware;

```suggestion
    hardware.enableRedistributableFirmware = true;
```
