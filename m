From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Fri, 28 Jun 2024 11:46:27 +0000
Message-ID: <316901.rc1658610318@nixpkgs.nixlore.dev>
In-Reply-To: <316901.rc1655361631@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.rc1655361631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1658610318
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15402,6 +15404,20 @@ self: super: with self; {
>  
>    tree-sitter = callPackage ../development/python-modules/tree-sitter { };
>  
> +  tree-sitter0_21 = callPackage ../development/python-modules/tree-sitter0_21 { };

I guess you should at least make yourself the maintainer rather then fabaff. I also don't know how to feel about keeping the older version alive, I guess it's fine as long as their is still upstream support, but once upstream drops support we kinda wann drop it as well I think.
