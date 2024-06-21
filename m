From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.5.25, 10.6.18, 10.11.8, 11.0.6
Date: Fri, 21 Jun 2024 13:55:42 +0000
Message-ID: <315099.rc1649002001@nixpkgs.nixlore.dev>
In-Reply-To: <315099.patch.e27837a7a56f@nixpkgs.nixlore.dev>
References: <315099@nixpkgs.nixlore.dev> <315099.patch.e27837a7a56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315099#discussion_r1649002001
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -58,10 +58,6 @@ let
>  
>        patches = [
>          ./patch/cmake-includedir.patch
> -
> -        # Fix build with libxml 2.12 and Clang 16.
> -        # https://github.com/MariaDB/server/pull/2983
> -        ./patch/0001-Fix-build-with-libxml2-2.12.patch

why was this file not deleted from the tree?
