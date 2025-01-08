From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Wed, 08 Jan 2025 03:09:05 +0000
Message-ID: <371977.rc1906301894@nixpkgs.nixlore.dev>
In-Reply-To: <371977.rc1906258706@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.rc1906258706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1906301894
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
> @@ -1,36 +1,27 @@
> [...]
>  
> -  buildInputs = [
> -    gtk3
> -    gtk-layer-shell
> -  ];
> +  buildInputs = [ gtk3 gtk-layer-shell ];
>  
>    meta = with lib; {

I'm not set up as a maintainer at the moment, I'll look into it
