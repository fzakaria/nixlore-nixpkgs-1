From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: fix dbus support
Date: Tue, 16 Jan 2024 12:59:59 +0000
Message-ID: <276693.rc1453395800@nixpkgs.nixlore.dev>
In-Reply-To: <276693.rc1437989088@nixpkgs.nixlore.dev>
References: <276693@nixpkgs.nixlore.dev> <276693.rc1437989088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276693#discussion_r1453395800
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -6,6 +6,37 @@ let
>  
>    cfg = config.services.shairport-sync;
>  
> +  # This is based off the upstream versions, but they can't be used directly because

> How's this?
> 
> [vs49688@20bd259](https://github.com/vs49688/nixpkgs/commit/20bd259c782a1126b8aa8bb089e6d5fc1dbf25de)

Nice. Could you update the PR?
