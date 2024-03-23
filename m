From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: 0.7.9_20230518 -> 0.7.9_20240229
Date: Sat, 23 Mar 2024 11:20:33 +0000
Message-ID: <292671.rc1536616424@nixpkgs.nixlore.dev>
In-Reply-To: <292671.patch.016963be7068@nixpkgs.nixlore.dev>
References: <292671@nixpkgs.nixlore.dev> <292671.patch.016963be7068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292671#discussion_r1536616424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -39,9 +39,10 @@ in stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "The Forth implementation of the GNU project";
> -    homepage = "https://github.com/forthy42/gforth";

I think it is worthwile to keep this as downloadUrl or so
