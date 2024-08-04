From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Sun, 04 Aug 2024 05:35:51 +0000
Message-ID: <301350.rc1703063130@nixpkgs.nixlore.dev>
In-Reply-To: <301350.rc1558112909@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.rc1558112909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1703063130
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1375,6 +1375,8 @@ with pkgs;
>  
>    substituteAllFiles = callPackage ../build-support/substitute-files/substitute-all-files.nix { };
>  
> +  substituteAttrs = callPackage ../build-support/substitute/substitute-attrs.nix { };

I decided to go with `substituteInPath` per Silvan's suggestion, but I _do_ like `replaceByAttrs` and could easily be swayed to that name.
