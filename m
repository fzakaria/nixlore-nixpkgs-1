From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-plus-icons: unstable-2023-12-07 -> 5.3.1
Date: Wed, 24 Apr 2024 07:01:03 +0000
Message-ID: <305716.rc1577380073@nixpkgs.nixlore.dev>
In-Reply-To: <305716.rc1574669731@nixpkgs.nixlore.dev>
References: <305716@nixpkgs.nixlore.dev> <305716.rc1574669731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305716#discussion_r1577380073
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -8,15 +8,15 @@
>  , hicolor-icon-theme
>  }:
>  
> -stdenvNoCC.mkDerivation {
> +stdenvNoCC.mkDerivation rec {

Done, and you forgot the closing bracket `)`.
