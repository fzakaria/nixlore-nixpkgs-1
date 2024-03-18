From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add slotThe as a maintainer
Date: Mon, 18 Mar 2024 18:48:21 +0000
Message-ID: <296977.rc1529078344@nixpkgs.nixlore.dev>
In-Reply-To: <296977.patch.240c39ef2e49@nixpkgs.nixlore.dev>
References: <296977@nixpkgs.nixlore.dev> <296977.patch.240c39ef2e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296977#discussion_r1529078344
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -37,7 +37,7 @@ let
>  
>    xmonad = if (cfg.config != null) then xmonad-config else xmonad-vanilla;
>  in {
> -  meta.maintainers = with maintainers; [ lassulus xaverdh ivanbrennan ];
> +  meta.maintainers = with maintainers; [ lassulus xaverdh ivanbrennan slotThe ];

Split this in a separate commit (no need for a new PR).
