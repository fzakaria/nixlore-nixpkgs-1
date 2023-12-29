From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: fix dbus support
Date: Fri, 29 Dec 2023 12:22:37 +0000
Message-ID: <276693.rc1438181436@nixpkgs.nixlore.dev>
In-Reply-To: <276693.rc1437989088@nixpkgs.nixlore.dev>
References: <276693@nixpkgs.nixlore.dev> <276693.rc1437989088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276693#discussion_r1438181436
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -6,6 +6,37 @@ let
>  
>    cfg = config.services.shairport-sync;
>  
> +  # This is based off the upstream versions, but they can't be used directly because

@SuperSandro2000 here's what I mean: https://github.com/vs49688/nixpkgs/commit/b0293d204050fe4200661bc5aa56e4c76f435f41
