From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Fri, 17 Jan 2025 21:36:10 +0000
Message-ID: <371977.rc1920791361@nixpkgs.nixlore.dev>
In-Reply-To: <371977.rc1906258706@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.rc1906258706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1920791361
X-GitHub-Login: eveeifyeve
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

Related resource: https://github.com/NixOS/nixpkgs/issues/208242
