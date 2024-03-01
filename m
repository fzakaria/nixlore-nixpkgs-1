From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rose-pine: init at 0-unstable-2024-03-01
Date: Fri, 01 Mar 2024 04:36:16 +0000
Message-ID: <292491.rc1508469664@nixpkgs.nixlore.dev>
In-Reply-To: <292491.rc1508465140@nixpkgs.nixlore.dev>
References: <292491@nixpkgs.nixlore.dev> <292491.rc1508465140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292491#discussion_r1508469664
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "fcitx5-rose-pine";
> +  version = "0-unstable-2024-03-01";
> +  
> +  src = fetchFromGitHub {
> +    owner = "rose-pine";
> +    repo = "fcitx5";
> +    rev = "148de09929c2e2f948376bb23bc25d72006403bc";
> +    hash = "0gywb8ykb2j3zyr20w1mc3f5xfw2aw4v9b821d55w36ja753k52a";

Set `hash = "";` and build the package.

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package:

> To test whether the package builds, run the following command from the root of the nixpkgs source tree:
> 
> ```
> $ nix-build -A some-package
> ```
> 
> where `some-package` should be the package name. You may want to add the flag `-K` to keep the temporary build directory in case something fails. If the build succeeds, a symlink `./result` to the package in the Nix store is created.
