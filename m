From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.lxml-stubs: 0.4.0 -> 0.5.1
Date: Wed, 28 Feb 2024 07:37:41 +0000
Message-ID: <290694.rc1505484496@nixpkgs.nixlore.dev>
In-Reply-To: <290694.rc1501696016@nixpkgs.nixlore.dev>
References: <290694@nixpkgs.nixlore.dev> <290694.rc1501696016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290694#discussion_r1505484496
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxml-stubs/default.nix b/pkgs/development/python-modules/lxml-stubs/default.nix
> @@ -9,27 +9,34 @@
> [...]
> -  version = "0.4.0";
> +  version = "0.5.1";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "lxml";
>      repo = "lxml-stubs";
> -    rev = version;

String literals should be avoided and going for the tag help during batch/mass updates if there is branch/tag confusion.
