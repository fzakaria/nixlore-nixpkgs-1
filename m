From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-community: 0.3.22 -> 0.3.24
Date: Sun, 18 May 2025 05:41:31 +0000
Message-ID: <408199.rc2094377661@nixpkgs.nixlore.dev>
In-Reply-To: <408199.rc2094372365@nixpkgs.nixlore.dev>
References: <408199@nixpkgs.nixlore.dev> <408199.rc2094372365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408199#discussion_r2094377661
X-GitHub-Login: drupol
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

bs4 seems to be available... https://search.nixos.org/packages?channel=24.11&show=python312Packages.beautifulsoup4&from=0&size=50&sort=relevance&type=packages&query=beautifulsoup
