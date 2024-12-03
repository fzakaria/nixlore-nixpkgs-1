From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 03 Dec 2024 13:19:51 +0000
Message-ID: <320783.rc1867710885@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1662867323@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1662867323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1867710885
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +      )
> +      (writeTextDir "setup.py"
> +        ''
> +          from platform import system
> +          from setuptools import Extension, setup
> +
> +
> +          setup(

Hi, thanks for the suggestion. Indeed, the file is present upstream and I added it.

However, since everything is generated, I am not sure if it is really helpful for us now?
