From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 1.3.2 -> 1.4.0
Date: Sat, 23 Mar 2024 10:39:31 +0000
Message-ID: <298047.rc1536611459@nixpkgs.nixlore.dev>
In-Reply-To: <298047.rc1536273808@nixpkgs.nixlore.dev>
References: <298047@nixpkgs.nixlore.dev> <298047.rc1536273808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298047#discussion_r1536611459
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-desktop-view/default.nix b/pkgs/desktops/budgie/budgie-desktop-view/default.nix
> @@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
>      gtk3
>    ];
>  
> +  mesonFlags = [ "-Dwerror=false" ];

Done
