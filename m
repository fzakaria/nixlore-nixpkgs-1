From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] das: 0.3.8 -> 1.0.3
Date: Mon, 19 Feb 2024 10:18:05 +0000
Message-ID: <289654.rc1494322744@nixpkgs.nixlore.dev>
In-Reply-To: <289654.patch.90abd5e27f7d@nixpkgs.nixlore.dev>
References: <289654@nixpkgs.nixlore.dev> <289654.patch.90abd5e27f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289654#discussion_r1494322744
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/das/package.nix b/pkgs/by-name/da/das/package.nix
> @@ -5,24 +5,24 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "snovvcrash";
>      repo = "DivideAndScan";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-a9gnEBTvZshw42M/GrpCgjZh6FOzL45aZqGRyeHO0ec=";
> +    hash = "sha256-3d2sYxht4AMxz9K7Hm9VYWJ0bTfVFeGZFC+wGwteXCQ=";

I'm getting a mismatch:

```bash
error: hash mismatch in fixed-output derivation '/nix/store/0w7lld3vrla8l63jkgaqjlgajpmah37r-source.drv':
         specified: sha256-3d2sYxht4AMxz9K7Hm9VYWJ0bTfVFeGZFC+wGwteXCQ=
            got:    sha256-WZmWpcBqxsNH96nVWwoepFhsvdxZpYKmAjNd7ghIJMA=
```
