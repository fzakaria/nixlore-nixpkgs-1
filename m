From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] libuv: expose 'toDisable' from nix
Date: Fri, 10 Nov 2023 17:10:41 +0000
Message-ID: <266241.rc1389667667@nixpkgs.nixlore.dev>
In-Reply-To: <266241.rc1389248090@nixpkgs.nixlore.dev>
References: <266241@nixpkgs.nixlore.dev> <266241.rc1389248090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266241#discussion_r1389667667
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -35,47 +37,48 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [ "out" "dev" ];
>  
> +  toDisable = [

I fully agree. Done
