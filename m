From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Tue, 03 Sep 2024 19:46:59 +0000
Message-ID: <263120.rc1742594036@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.6d3cc7422121@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.6d3cc7422121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1742594036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spnavcfg/default.nix b/pkgs/applications/misc/spnavcfg/default.nix
> @@ -1,33 +1,28 @@
> [...]
> +  nativeBuildInputs = [ pkg-config wrapQtAppsHook ];
> +  buildInputs = [ qtbase libspnav ];
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ gtk2 ];
> -
> -  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
> +  #makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];

Please drop the comment
