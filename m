From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Fri, 20 Dec 2024 07:24:17 +0000
Message-ID: <357313.rc1893565676@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1889338779@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1889338779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1893565676
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
> @@ -4,56 +4,60 @@
> [...]
> -  version = "0.0.46";
> +  version = "0.1.4";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "outlines-dev";
>      repo = pname;
>      rev = "refs/tags/${version}";

Fixed. Seems like support for passing through `tag` was from after this PR, but it worked after a rebase.
