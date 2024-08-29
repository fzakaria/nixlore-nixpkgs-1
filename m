From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weblate: 5.6.2 -> 5.7
Date: Thu, 29 Aug 2024 02:00:15 +0000
Message-ID: <334849.rc1735471907@nixpkgs.nixlore.dev>
In-Reply-To: <334849.patch.ca18f1c19126@nixpkgs.nixlore.dev>
References: <334849@nixpkgs.nixlore.dev> <334849.patch.ca18f1c19126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334849#discussion_r1735471907
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -47,35 +47,23 @@ python.pkgs.buildPythonApplication rec {
>      owner = "WeblateOrg";
>      repo = "weblate";
>      rev = "weblate-${version}";
> -    sha256 = "sha256-t/hnigsKjdWCkUd8acNWhYVFmZ7oGn74+12347MkFgM=";
> +    sha256 = "sha256-h5+0lOMD+H0ehtZ0bngA9bI5va1I5KjZH9boaEtXJPo=";

```suggestion
    hash = "sha256-h5+0lOMD+H0ehtZ0bngA9bI5va1I5KjZH9boaEtXJPo=";
```
