From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.owslib: 0.31.0 -> 0.32.0
Date: Sat, 26 Oct 2024 10:37:48 +0000
Message-ID: <351024.rc1817771180@nixpkgs.nixlore.dev>
In-Reply-To: <351024.rc1816321453@nixpkgs.nixlore.dev>
References: <351024@nixpkgs.nixlore.dev> <351024.rc1816321453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351024#discussion_r1817771180
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
> @@ -2,41 +2,39 @@
> [...]
>      repo = "OWSLib";
> -    rev = version;
> -    hash = "sha256-vjJsLavVOqTTrVtYbtA0G+nl0HanKeGtzNFFj92Frw8=";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-q2O9FNBszNWfL1ekcohSd1RbdLFu8c+zxi+UFeQ7/mk=";
>    };
>  
>    postPatch = ''

The `postPatch` section can not be removed as we still need to get rid to the doctests.
