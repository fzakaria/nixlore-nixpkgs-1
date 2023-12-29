From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: fix dbus support
Date: Fri, 29 Dec 2023 05:04:36 +0000
Message-ID: <276693.rc1437989088@nixpkgs.nixlore.dev>
In-Reply-To: <276693.patch.a319ab544f7b@nixpkgs.nixlore.dev>
References: <276693@nixpkgs.nixlore.dev> <276693.patch.a319ab544f7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276693#discussion_r1437989088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -6,6 +6,37 @@ let
>  
>    cfg = config.services.shairport-sync;
>  
> +  # This is based off the upstream versions, but they can't be used directly because

Could we easily patch it or would that complicate the build to much?
