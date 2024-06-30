From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable CONFIG_SND_HDA_CODEC_CS8409
Date: Sun, 30 Jun 2024 20:10:16 +0000
Message-ID: <322968.rc1660274489@nixpkgs.nixlore.dev>
In-Reply-To: <322968.rc1660089610@nixpkgs.nixlore.dev>
References: <322968@nixpkgs.nixlore.dev> <322968.rc1660089610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322968#discussion_r1660274489
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -511,6 +511,7 @@ let
>        # Support configuring jack functions via fw mechanism at boot
>        SND_HDA_PATCH_LOADER = yes;
>        SND_HDA_CODEC_CA0132_DSP = whenOlder "5.7" yes; # Enable DSP firmware loading on Creative Soundblaster Z/Zx/ZxR/Recon
> +      SND_HDA_CODEC_CS8409 = module; # Cirrus Logic HDA Bridge CS8409

kernel >=6.6 should be an safe option for official 24.05 supporting this hardware
