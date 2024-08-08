From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.tree-sitter_0_21: remove from propagated dependencies
Date: Thu, 08 Aug 2024 04:09:30 +0000
Message-ID: <332747.rc1708561693@nixpkgs.nixlore.dev>
In-Reply-To: <332747.rc1708170984@nixpkgs.nixlore.dev>
References: <332747@nixpkgs.nixlore.dev> <332747.rc1708170984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332747#discussion_r1708561693
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15814,7 +15814,7 @@ self: super: with self; {
>  
>    tree-sitter = callPackage ../development/python-modules/tree-sitter { };
>  
> -  tree-sitter0_21 = callPackage ../development/python-modules/tree-sitter0_21 { };
> +  tree-sitter_0_21 = callPackage ../development/python-modules/tree-sitter/0_21.nix { };

> > Would have been ideal to add an entry in python-aliases for the rename.
>
> Certainly, but it's an internal package and I didn't want to pollute the namespace too much.

Also, that attribute was there for a ~month or less, and it is an outdated version, so I barely think anyone had started using it externally.
