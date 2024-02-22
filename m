From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gaphor: 2.8.2 -> 2.23.2
Date: Thu, 22 Feb 2024 19:48:00 +0000
Message-ID: <283526.rc1499854113@nixpkgs.nixlore.dev>
In-Reply-To: <283526.patch.819da7de92a2@nixpkgs.nixlore.dev>
References: <283526@nixpkgs.nixlore.dev> <283526.patch.819da7de92a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283526#discussion_r1499854113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-archon/default.nix b/pkgs/development/python-modules/pytest-archon/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # Using the recommended naming, I get Invalid version: '0.0.6-unstable-2023-12-18'
> +  version = "0.0.6";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jwbargsten";
> +    repo = "pytest-archon";
> +    rev = "ac5a8763d4fd85f2079f0b8340831fc3e70834e4";

```suggestion
    rev = "v${version}";
```
the repo has tags
