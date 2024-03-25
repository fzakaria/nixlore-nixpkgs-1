From: "jab" <jab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bidict: minor fixes
Date: Mon, 25 Mar 2024 18:54:16 +0000
Message-ID: <296187.rc1538086395@nixpkgs.nixlore.dev>
In-Reply-To: <296187.rc1538071774@nixpkgs.nixlore.dev>
References: <296187@nixpkgs.nixlore.dev> <296187.rc1538071774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296187#discussion_r1538086395
X-GitHub-Login: jab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidict/default.nix b/pkgs/development/python-modules/bidict/default.nix
> @@ -28,31 +25,37 @@ buildPythonPackage rec {
> [...]
> -    sphinx
> +    wheel
>    ];
>  
>    nativeCheckInputs = [
>      hypothesis
> -    py
> +    pytest

Thanks for the quick response and for catching that! Removed `pytest` in the latest revision. Is this now good to merge?
