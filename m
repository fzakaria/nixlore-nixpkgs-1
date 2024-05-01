From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openrazer: add additional battery notifier options
Date: Wed, 01 May 2024 12:34:50 +0000
Message-ID: <273761.rc1586250813@nixpkgs.nixlore.dev>
In-Reply-To: <273761.patch.e4af581d2f09@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev> <273761.patch.e4af581d2f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761#discussion_r1586250813
X-GitHub-Login: nicoonoclaste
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

I'm going to assume this wasn't a deliberate change, since it wasn't documented in the commit messages, and just handle the merge conflict.
