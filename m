From: "Kabbone" <Kabbone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Mon, 07 Jul 2025 10:43:01 +0000
Message-ID: <420722.rc2189667045@nixpkgs.nixlore.dev>
In-Reply-To: <420722.rc2187768511@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev> <420722.rc2187768511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#discussion_r2189667045
X-GitHub-Login: Kabbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -179,13 +221,13 @@ in
>  
>          umask 0177
>          # 1. Overwrite registration tokens in config
> -        # 2. If environment variable MAUTRIX_WHATSAPP_BRIDGE_LOGIN_SHARED_SECRET
> +        # 2. If environment variable MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET

missed, thx!
