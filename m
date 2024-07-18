From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rinutils: 0.10.2 -> 0.10.3
Date: Thu, 18 Jul 2024 22:51:37 +0000
Message-ID: <327993.rc1683582180@nixpkgs.nixlore.dev>
In-Reply-To: <327993.patch.94054c411f3b@nixpkgs.nixlore.dev>
References: <327993@nixpkgs.nixlore.dev> <327993.patch.94054c411f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327993#discussion_r1683582180
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rinutils/default.nix b/pkgs/development/libraries/rinutils/default.nix
> @@ -7,22 +7,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rinutils";
> -  version = "0.10.2";
> +  version = "0.10.3";
>  
>    src = fetchurl {

Can we use `fetchFromGitHub`?
