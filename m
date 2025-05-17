From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrencode: fix build failure
Date: Sat, 17 May 2025 16:21:07 +0000
Message-ID: <407835.rc2094159690@nixpkgs.nixlore.dev>
In-Reply-To: <407835.rc2094140393@nixpkgs.nixlore.dev>
References: <407835@nixpkgs.nixlore.dev> <407835.rc2094140393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407835#discussion_r2094159690
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrencode/package.nix b/pkgs/by-name/qr/qrencode/package.nix
> @@ -20,21 +22,32 @@ stdenv.mkDerivation (finalAttrs: rec {
>    ];
>  
>    src = fetchurl {

Thanks for the suggestion. I'll update the PR soon.
