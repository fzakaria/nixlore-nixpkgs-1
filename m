From: "jesseylin" <jesseylin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibtool: init
Date: Sun, 07 Jan 2024 21:16:32 +0000
Message-ID: <279450.rc1444074041@nixpkgs.nixlore.dev>
In-Reply-To: <279450.rc1444072992@nixpkgs.nixlore.dev>
References: <279450@nixpkgs.nixlore.dev> <279450.rc1444072992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279450#discussion_r1444074041
X-GitHub-Login: jesseylin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19527,6 +19527,8 @@ with pkgs;
>  
>    libtool_2 = callPackage ../development/tools/misc/libtool/libtool2.nix { };
>  
> +  glibtool = callPackage ../development/tools/misc/libtool/glibtool.nix { };

Done.
