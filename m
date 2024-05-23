From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayatana-indicator-sound: init & add to Lomiri
Date: Thu, 23 May 2024 12:02:25 +0000
Message-ID: <305127.rc1611572590@nixpkgs.nixlore.dev>
In-Reply-To: <305127.rc1608394079@nixpkgs.nixlore.dev>
References: <305127@nixpkgs.nixlore.dev> <305127.rc1608394079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305127#discussion_r1611572590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
> @@ -38,6 +38,7 @@ in {
>        ]);
>      };
>  
> +    hardware.pulseaudio.enable = lib.mkDefault true;

Pipewire has lots of nice features for example you can easily switch the BT codec without digging deep into the menues.
