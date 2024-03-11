From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.6.0.1 -> 1.7.1
Date: Mon, 11 Mar 2024 16:06:41 +0000
Message-ID: <292320.rc1519982549@nixpkgs.nixlore.dev>
In-Reply-To: <292320.rc1519979775@nixpkgs.nixlore.dev>
References: <292320@nixpkgs.nixlore.dev> <292320.rc1519979775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292320#discussion_r1519982549
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -2,23 +2,20 @@
> [...]
>  
>    dontConfigure = true;
>    dontBuild = true;
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  # https://github.com/89luca89/distrobox/pull/1080
> -  patches = [ ./always-mount-nix.patch ];

True.
