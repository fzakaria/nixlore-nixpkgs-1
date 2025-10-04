From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: refactor
Date: Sat, 04 Oct 2025 13:28:13 +0000
Message-ID: <370207.rc2403974655@nixpkgs.nixlore.dev>
In-Reply-To: <370207.patch.0f24eeac44b3@nixpkgs.nixlore.dev>
References: <370207@nixpkgs.nixlore.dev> <370207.patch.0f24eeac44b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370207#discussion_r2403974655
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -12,89 +13,49 @@ let
> [...]
> -      [ "services" "mbpfan" "minFanSpeed" ]
> -      [ "services" "mbpfan" "settings" "general" "min_fan1_speed" ]
> -    )
> -    (lib.mkRenamedOptionModule
> -      [ "services" "mbpfan" "maxFanSpeed" ]
> -      [ "services" "mbpfan" "settings" "general" "max_fan1_speed" ]
> -    )
> -  ];

We should keep this for compatibility.
