From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Keyd application mapping
Date: Sat, 13 Jan 2024 11:27:17 +0000
Message-ID: <279348.rc1451462890@nixpkgs.nixlore.dev>
In-Reply-To: <279348.patch.44c33507363e@nixpkgs.nixlore.dev>
References: <279348@nixpkgs.nixlore.dev> <279348.patch.44c33507363e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348#discussion_r1451462890
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -140,10 +188,8 @@ in
>            config.users.groups.uinput.name
>          ];
>  
> -        RuntimeDirectory = "keyd";
> -
>          # Hardening
> -        CapabilityBoundingSet = [ "CAP_SYS_NICE" ];
> +        # CapabilityBoundingSet = [ "CAP_SYS_NICE" ];

This is not a complete list of capabilities, so just remove one if you don't need it :)
