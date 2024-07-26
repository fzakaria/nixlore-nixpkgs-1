From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.inflect: 7.2.1 -> 7.3.1
Date: Fri, 26 Jul 2024 13:23:24 +0000
Message-ID: <329679.rc1693057163@nixpkgs.nixlore.dev>
In-Reply-To: <329679.rc1691859062@nixpkgs.nixlore.dev>
References: <329679@nixpkgs.nixlore.dev> <329679.rc1691859062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329679#discussion_r1693057163
X-GitHub-Login: natsukium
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

Please stop the pointless discussion.
https://github.com/NixOS/nixpkgs/pull/265993/files#r1385614792
