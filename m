From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia-vaapi-driver: cleanup and 575 fix patches
Date: Thu, 29 May 2025 13:22:38 +0000
Message-ID: <411869.rc2113936477@nixpkgs.nixlore.dev>
In-Reply-To: <411869.rc2112685167@nixpkgs.nixlore.dev>
References: <411869@nixpkgs.nixlore.dev> <411869.rc2112685167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411869#discussion_r2113936477
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9188,8 +9188,6 @@ with pkgs;
>      nvidia-docker
>      ;
>  
> -  nvidia-vaapi-driver = lib.hiPrio (callPackage ../development/libraries/nvidia-vaapi-driver { });

Found it: #165064 although I'm not sure how relevant that still is
