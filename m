From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mlv-app: unbreak, modernize, 1.14 -> 1.15
Date: Tue, 22 Apr 2025 21:14:23 +0000
Message-ID: <400723.rc2054889785@nixpkgs.nixlore.dev>
In-Reply-To: <400723.patch.d9264f796b0b@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev> <400723.patch.d9264f796b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723#discussion_r2054889785
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10549,7 +10549,7 @@ with pkgs;
>  
>    mlt = darwin.apple_sdk_11_0.callPackage ../development/libraries/mlt { };
>  
> -  mlv-app = libsForQt5.callPackage ../applications/video/mlv-app { };
> +  mlv-app = callPackage ../applications/video/mlv-app { };

We can move it to `by-name` now
