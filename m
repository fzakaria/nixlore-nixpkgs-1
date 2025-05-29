From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia-vaapi-driver: cleanup and 575 fix patches
Date: Thu, 29 May 2025 00:10:59 +0000
Message-ID: <411869.rc2112950462@nixpkgs.nixlore.dev>
In-Reply-To: <411869.rc2112685167@nixpkgs.nixlore.dev>
References: <411869@nixpkgs.nixlore.dev> <411869.rc2112685167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411869#discussion_r2112950462
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9188,8 +9188,6 @@ with pkgs;
>      nvidia-docker
>      ;
>  
> -  nvidia-vaapi-driver = lib.hiPrio (callPackage ../development/libraries/nvidia-vaapi-driver { });

I don't remember adding this, do we have colliding files from other packages?
