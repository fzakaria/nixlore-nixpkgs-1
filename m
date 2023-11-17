From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support ipvlan and ipvtap configurations in nixos/networkd
Date: Fri, 17 Nov 2023 22:44:36 +0000
Message-ID: <268180.rc1397965450@nixpkgs.nixlore.dev>
In-Reply-To: <268180.rc1397949084@nixpkgs.nixlore.dev>
References: <268180@nixpkgs.nixlore.dev> <268180.rc1397949084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268180#discussion_r1397965450
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -191,6 +202,10 @@ let
>          (assertValueOneOf "ReorderHeader" boolValues)
>        ];
>  
> +      sectionIPVLAN = checkUnitConfig "IPVLAN" ipVlanVtapChecks;
> +
> +      sectionIPVTAP = checkUnitConfig "IPVLAN" ipVlanVtapChecks;

🤦🏻 Thanks. Fixed.
