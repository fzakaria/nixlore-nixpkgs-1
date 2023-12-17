From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: fix configurePhase with withCuda=true
Date: Sun, 17 Dec 2023 23:51:55 +0000
Message-ID: <275092.rc1429314959@nixpkgs.nixlore.dev>
In-Reply-To: <275092.patch.8db5a1a6b911@nixpkgs.nixlore.dev>
References: <275092@nixpkgs.nixlore.dev> <275092.patch.8db5a1a6b911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275092#discussion_r1429314959
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcl/default.nix b/pkgs/development/libraries/pcl/default.nix
> @@ -18,7 +18,7 @@
>  , Cocoa
>  , AGL
>  , OpenGL
> -, withCuda ? false, cudatoolkit
> +, withCuda ? false, cudaPackages

May I ask you to also change `false` to `config.cudaSupport`?
