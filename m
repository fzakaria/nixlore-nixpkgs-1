From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Mon, 05 Aug 2024 11:07:58 +0000
Message-ID: <301350.rc1703948333@nixpkgs.nixlore.dev>
In-Reply-To: <301350.rc1558112909@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.rc1558112909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1703948333
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1375,6 +1375,8 @@ with pkgs;
>  
>    substituteAllFiles = callPackage ../build-support/substitute-files/substitute-all-files.nix { };
>  
> +  substituteAttrs = callPackage ../build-support/substitute/substitute-attrs.nix { };

How about `replaceInPath`?

> This isn't [Nix substitution](https://nixos.org/manual/nix/stable/glossary#gloss-substituter)
