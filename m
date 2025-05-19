From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-community: 0.3.22 -> 0.3.24
Date: Mon, 19 May 2025 18:21:46 +0000
Message-ID: <408199.rc2096271791@nixpkgs.nixlore.dev>
In-Reply-To: <408199.rc2094372365@nixpkgs.nixlore.dev>
References: <408199@nixpkgs.nixlore.dev> <408199.rc2094372365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408199#discussion_r2096271791
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
> @@ -62,6 +64,10 @@ buildPythonPackage rec {
>      "tenacity"
>    ];
>  
> +  pythonRemoveDeps = [
> +    "bs4"

I'll file an upstream patch. 

From https://pypi.org/project/bs4/

> This is a dummy package designed to prevent namesquatting on PyPI. You should install [beautifulsoup4](https://pypi.python.org/pypi/beautifulsoup4) instead.
