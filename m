From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibtool: init
Date: Sun, 07 Jan 2024 21:08:20 +0000
Message-ID: <279450.rc1444072992@nixpkgs.nixlore.dev>
In-Reply-To: <279450@nixpkgs.nixlore.dev>
References: <279450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279450#discussion_r1444072992
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19527,6 +19527,8 @@ with pkgs;
>  
>    libtool_2 = callPackage ../development/tools/misc/libtool/libtool2.nix { };
>  
> +  glibtool = callPackage ../development/tools/misc/libtool/glibtool.nix { };

Please move the package to `pkgs/by-name/gl/glibtool/package.nix` and remove this line, thanks.
