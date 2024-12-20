From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyright: 1.1.382 -> 1.1.391
Date: Fri, 20 Dec 2024 15:35:46 +0000
Message-ID: <350940.rc1894082478@nixpkgs.nixlore.dev>
In-Reply-To: <350940.patch.26713f779299@nixpkgs.nixlore.dev>
References: <350940@nixpkgs.nixlore.dev> <350940.patch.26713f779299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350940#discussion_r1894082478
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyright/package.nix b/pkgs/by-name/py/pyright/package.nix
> @@ -1,13 +1,19 @@
> [...]
>  let
> -  version = "1.1.382";
> +  version = "1.1.391";
>  
>    src = fetchFromGitHub {
>      owner = "Microsoft";
>      repo = "pyright";
>      rev = "${version}";

```suggestion
    tag = version
```
Could you also use `src.tag` in `meta.changelog` too please ?
