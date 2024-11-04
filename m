From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: reference bluez doc in descriptions
Date: Mon, 04 Nov 2024 15:13:49 +0000
Message-ID: <352965.rc1827899133@nixpkgs.nixlore.dev>
In-Reply-To: <352965.patch.0d0690dc79bd@nixpkgs.nixlore.dev>
References: <352965@nixpkgs.nixlore.dev> <352965.patch.0d0690dc79bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352965#discussion_r1827899133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -74,7 +77,10 @@ in
>              ClassicBondedOnly = true;
>            };
>          };
> -        description = "Set configuration for the input service (/etc/bluetooth/input.conf).";
> +        description = ''
> +          Set configuration for the input service (/etc/bluetooth/input.conf).
> +          See <https://github.com/bluez/bluez/blob/master/src/main.conf> for full list of options.

```suggestion
          See <https://github.com/bluez/bluez/blob/master/profiles/input/input.conf> for full list of options.
```
