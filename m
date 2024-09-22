From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mkdocs-material-insiders: init at 9.5.36-insiders-4.53.13
Date: Sun, 22 Sep 2024 19:45:38 +0000
Message-ID: <343788.rc1770622704@nixpkgs.nixlore.dev>
In-Reply-To: <343788.patch.b30ee2467274@nixpkgs.nixlore.dev>
References: <343788@nixpkgs.nixlore.dev> <343788.patch.b30ee2467274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343788#discussion_r1770622704
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7915,6 +7915,8 @@ self: super: with self; {
>  
>    mkdocs-git-authors-plugin = callPackage ../development/python-modules/mkdocs-git-authors-plugin { };
>  
> +  mkdocs-git-committers-plugin-2 = callPackage ../development/python-modules/mkdocs-git-committers-plugin-2 { };

I'm a bit rusty on Python packaging, since those are not libraries could they not go under the by-name overlay?
