From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnulib: 20210702 -> 20231109
Date: Fri, 10 Nov 2023 11:38:42 +0000
Message-ID: <266557.rc1389288917@nixpkgs.nixlore.dev>
In-Reply-To: <266557.patch.07b8ca7ea175@nixpkgs.nixlore.dev>
References: <266557@nixpkgs.nixlore.dev> <266557.patch.07b8ca7ea175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266557#discussion_r1389288917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
> @@ -1,13 +1,13 @@
> [...]
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "gnulib";
> -  version = "20210702";
> +  version = "20231109";
>  
>    src = fetchgit {

Can we use fetchFromSavannah here?
