From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/labwc: init
Date: Fri, 05 Jan 2024 13:17:35 +0000
Message-ID: <278819.rc1442867955@nixpkgs.nixlore.dev>
In-Reply-To: <278819.patch.ca9c705bfd7d@nixpkgs.nixlore.dev>
References: <278819@nixpkgs.nixlore.dev> <278819.patch.ca9c705bfd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278819#discussion_r1442867955
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
> @@ -70,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonEnable "xwayland" true)
>    ];
>  
> +  passthru = {

Split this in a different commit.
