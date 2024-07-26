From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.inflect: 7.2.1 -> 7.3.1
Date: Fri, 26 Jul 2024 13:05:20 +0000
Message-ID: <329679.rc1693034769@nixpkgs.nixlore.dev>
In-Reply-To: <329679.rc1691859062@nixpkgs.nixlore.dev>
References: <329679@nixpkgs.nixlore.dev> <329679.rc1691859062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329679#discussion_r1693034769
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflect/default.nix b/pkgs/development/python-modules/inflect/default.nix
> @@ -1,31 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jaraco";
> +    repo = "inflect";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-J0XgSKPzZIt/7WnMGARXpyYzagBGiqRiuNmNnGKDBrs=";
>    };
>  
> -  nativeBuildInputs = [ setuptools-scm ];

Don't worry, it has been merged already: https://github.com/NixOS/nixpkgs/pull/330114
