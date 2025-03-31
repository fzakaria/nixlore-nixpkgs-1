From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: 4.2.3 -> 4.2.6, nixos/tests/netbox: Adjust tests for Netbox 4.2.5+
Date: Mon, 31 Mar 2025 17:26:37 +0000
Message-ID: <394329.rc2021441032@nixpkgs.nixlore.dev>
In-Reply-To: <394329.patch.42c621ba724e@nixpkgs.nixlore.dev>
References: <394329@nixpkgs.nixlore.dev> <394329.patch.42c621ba724e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394329#discussion_r2021441032
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -782,10 +782,10 @@ in {
>    networking.scripted = handleTest ./networking/networkd-and-scripted.nix { networkd = false; };
>    networking.networkd = handleTest ./networking/networkd-and-scripted.nix { networkd = true; };
>    networking.networkmanager = handleTest ./networking/networkmanager.nix {};
> -  netbox_3_6 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_3_6; };
> -  netbox_3_7 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_3_7; };
> -  netbox_4_1 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_4_1; };
> -  netbox_4_2 = handleTest ./web-apps/netbox.nix { netbox = pkgs.netbox_4_2; };
> +  netbox_3_6 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_3_6; };

There're no `pkgs.netbox_3_6`
```suggestion
```
