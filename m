From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] distrobox: 1.5.0.2 -> 1.6.0.1
Date: Tue, 12 Dec 2023 16:42:23 +0000
Message-ID: <268800.rc1424289583@nixpkgs.nixlore.dev>
In-Reply-To: <268800.rc1423066057@nixpkgs.nixlore.dev>
References: <268800@nixpkgs.nixlore.dev> <268800.rc1423066057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268800#discussion_r1424289583
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -2,19 +2,22 @@
> [...]
>    };
>  
>    dontConfigure = true;
>    dontBuild = true;
>  
>    nativeBuildInputs = [ makeWrapper ];
> +
> +  patches = [ ./always-mount-nix.patch ];

Added a reference to the upstream PR
