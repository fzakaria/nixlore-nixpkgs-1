From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.126.2 -> 0.126.3
Date: Fri, 17 May 2024 09:21:29 +0000
Message-ID: <312404.rc1604620309@nixpkgs.nixlore.dev>
In-Reply-To: <312404.patch.e17488e8fbbb@nixpkgs.nixlore.dev>
References: <312404@nixpkgs.nixlore.dev> <312404.patch.e17488e8fbbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312404#discussion_r1604620309
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-automation/evcc/default.nix b/pkgs/servers/home-automation/evcc/default.nix
> @@ -72,14 +71,35 @@ buildGoModule rec {
>      make ui
>    '';
>  
> -  doCheck = !stdenv.isDarwin; # tries to bind to local network, doesn't work in darwin sandbox
> +  #doCheck = !stdenv.isDarwin; # tries to bind to local network, doesn't work in darwin sandbox

remove comment
