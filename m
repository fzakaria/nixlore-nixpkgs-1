From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Thu, 05 Sep 2024 13:04:59 +0000
Message-ID: <339787.rc1745502405@nixpkgs.nixlore.dev>
In-Reply-To: <339787.rc1745499968@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev> <339787.rc1745499968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#discussion_r1745502405
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -10,10 +16,32 @@ in
> [...]
> +      default = { };
> +      type = lib.types.submodule { freeformType = settingsFormat.type; };
> +    };
>    };
>  
>    config = lib.mkIf cfg.enable {
> -    meta.maintainers = with lib.maintainers; [ tomfitzhenry ];
> +    meta.maintainers = with lib.maintainers; [ hustlerone ];

https://github.com/NixOS/nixpkgs/pull/333616
