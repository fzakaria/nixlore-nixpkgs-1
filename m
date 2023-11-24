From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Fri, 24 Nov 2023 23:09:03 +0000
Message-ID: <268588.rc1404672360@nixpkgs.nixlore.dev>
In-Reply-To: <268588.r1748470838@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.r1748470838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1404672360
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -240,6 +240,8 @@ with pkgs;
>  
>    alire = callPackage ../development/tools/build-managers/alire { };
>  
> +  alp = callPackage ../by-name/al/alp/package.nix { };

??
