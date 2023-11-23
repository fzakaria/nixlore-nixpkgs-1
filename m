From: "gernotfeichter" <gernotfeichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Thu, 23 Nov 2023 20:09:18 +0000
Message-ID: <268588.rc1403700289@nixpkgs.nixlore.dev>
In-Reply-To: <268588.rc1403376425@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.rc1403376425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1403700289
X-GitHub-Login: gernotfeichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -240,6 +240,8 @@ with pkgs;
>  
>    alire = callPackage ../development/tools/build-managers/alire { };
>  
> +  alp = callPackage ../by-name/al/alp/package.nix { };
> +

applied and squashed
