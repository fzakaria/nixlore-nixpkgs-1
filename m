From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Wed, 12 Jun 2024 06:08:34 +0000
Message-ID: <318552.rc1635864733@nixpkgs.nixlore.dev>
In-Reply-To: <318552.rc1635655110@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.rc1635655110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1635864733
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3674,6 +3674,8 @@ with pkgs;
>  
>    dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
>  
> +  doomsday-engine3 = callPackage ../by-name/do/doomsday-engine/3.x.nix { };

Doomsday 3 is still very much WIP as far as I can tell, such that it's honestly a minor miracle that it even works. There are no official builds available and Nixpkgs will possibly be the only place where binaries for Doomsday 3 exist outside of the author's dev environment. Therefore I don't think it's sound to offer it as the default option even though it appears to work just fine for me
