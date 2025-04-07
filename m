From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: unstable-2019-05-07 -> 0-unstable-2025-01-05, unbreak
Date: Mon, 07 Apr 2025 18:40:14 +0000
Message-ID: <396882.rc2031800015@nixpkgs.nixlore.dev>
In-Reply-To: <396882.patch.b8d1fe7fa3d0@nixpkgs.nixlore.dev>
References: <396882@nixpkgs.nixlore.dev> <396882.patch.b8d1fe7fa3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396882#discussion_r2031800015
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lifelines/package.nix b/pkgs/by-name/li/lifelines/package.nix
> @@ -43,11 +32,11 @@ stdenv.mkDerivation {
>      bison
>    ];
>  
> -  meta = with lib; {

this is just a personal nit of mine, not needed for the update, but since I was updating the file anyways I figured I'd make the change
