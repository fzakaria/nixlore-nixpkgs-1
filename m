From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-community: 0.3.22 -> 0.3.24
Date: Sun, 18 May 2025 05:39:57 +0000
Message-ID: <408199.rc2094377359@nixpkgs.nixlore.dev>
In-Reply-To: <408199.rc2094372365@nixpkgs.nixlore.dev>
References: <408199@nixpkgs.nixlore.dev> <408199.rc2094372365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408199#discussion_r2094377359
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

It's not available and is only used for formatting a single test's results.
