From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdfdom: 3.3.1 -> 4.0.0
Date: Thu, 08 Feb 2024 23:52:04 +0000
Message-ID: <282671.rc1483716037@nixpkgs.nixlore.dev>
In-Reply-To: <282671.rc1478442236@nixpkgs.nixlore.dev>
References: <282671@nixpkgs.nixlore.dev> <282671.rc1478442236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282671#discussion_r1483716037
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/urdfdom-headers/default.nix b/pkgs/development/libraries/urdfdom-headers/default.nix
> @@ -2,20 +2,20 @@
> [...]
>    };
>  
>    patches = [
>      # Fix CMake relative install dir assumptions (https://github.com/ros/urdfdom_headers/pull/66)
>      (fetchpatch {
> -      url = "https://github.com/ros/urdfdom_headers/commit/c9c993147bbf18d5ec83bae684c5780281e529b4.patch";
> -      hash = "sha256-BnYPdcetYSim2O1R38N0d1tY0Id++AgKNic8+dlM6Vg=";
> +      url = "https://github.com/ros/urdfdom_headers/commit/6e0cea148c3a7123f8367cd48d5709a4490c32f1.patch";

The link is in the comment, I don't see why it needs to be in the URL.
