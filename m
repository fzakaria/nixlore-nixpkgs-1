From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: fix dbus support
Date: Sat, 30 Dec 2023 15:47:36 +0000
Message-ID: <276693.rc1438636725@nixpkgs.nixlore.dev>
In-Reply-To: <276693.rc1437989088@nixpkgs.nixlore.dev>
References: <276693@nixpkgs.nixlore.dev> <276693.rc1437989088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276693#discussion_r1438636725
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

>> Another option is to simply remove the ability to set the user/group, and force it to shairport-sync so the upstream policies can be used directly.
>
> I am not sure what other people think but if upstream doesn't support it either, that might make things just way easier.

I would be 100% for this, just to keep things simple.
