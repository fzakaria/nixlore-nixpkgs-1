From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openrazer: add additional battery notifier options
Date: Wed, 01 May 2024 14:24:56 +0000
Message-ID: <273761.rc1586354469@nixpkgs.nixlore.dev>
In-Reply-To: <273761.rc1586250813@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev> <273761.rc1586250813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761#discussion_r1586354469
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -80,12 +82,47 @@ in
>  
>        mouseBatteryNotifier = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = false;

Not sure I remember why I did this anymore, but reverting it is fine :smile:
