From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] libuv: expose 'toDisable' from nix
Date: Fri, 10 Nov 2023 10:55:31 +0000
Message-ID: <266241.rc1389248090@nixpkgs.nixlore.dev>
In-Reply-To: <266241.patch.cc0459249ef1@nixpkgs.nixlore.dev>
References: <266241@nixpkgs.nixlore.dev> <266241.patch.cc0459249ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266241#discussion_r1389248090
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -35,47 +37,48 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [ "out" "dev" ];
>  
> +  toDisable = [

What do you think of renaming this attribute to `disabledTests`?
