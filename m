From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: pin golang
Date: Fri, 03 Nov 2023 20:14:56 +0000
Message-ID: <264136.rc1382159597@nixpkgs.nixlore.dev>
In-Reply-To: <264136.patch.4396643abec3@nixpkgs.nixlore.dev>
References: <264136@nixpkgs.nixlore.dev> <264136.patch.4396643abec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264136#discussion_r1382159597
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35668,7 +35668,7 @@ with pkgs;
>  
>    taizen = callPackage ../applications/misc/taizen { };
>  
> -  talosctl = callPackage ../applications/networking/cluster/talosctl { };
> +  talosctl = callPackage ../applications/networking/cluster/talosctl { buildGoModule =  buildGo120Module; };

Can you add this to a separate line?
