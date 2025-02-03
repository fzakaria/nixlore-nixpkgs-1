From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Mon, 03 Feb 2025 16:19:35 +0000
Message-ID: <379118.rc1939671032@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.a05198804cdf@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.a05198804cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1939671032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/nfc-nci.nix b/nixos/modules/hardware/nfc-nci.nix
> @@ -0,0 +1,168 @@
> [...]
> +              }
> +      '';
> +      NXP_NFC_PROPRIETARY_CFG = "{05:FF:FF:06:81:80:70:FF:FF}";
> +      NXP_EXT_TVDD_CFG = "0x01";
> +      NXP_EXT_TVDD_CFG_1 = ''
> +        {20, 02, 07, 01,
> +                A0, 0E, 03, 16, 09, 00
> +              }'';

```suggestion
      NXP_EXT_TVDD_CFG_1 = ''
        {20, 02, 07, 01,
                A0, 0E, 03, 16, 09, 00
              }
      '';
```
