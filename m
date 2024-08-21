From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nyxt bundled dependencies
Date: Wed, 21 Aug 2024 08:53:11 +0000
Message-ID: <321845.rc1724689451@nixpkgs.nixlore.dev>
In-Reply-To: <321845.patch.bab6f05d1949@nixpkgs.nixlore.dev>
References: <321845@nixpkgs.nixlore.dev> <321845.patch.bab6f05d1949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321845#discussion_r1724689451
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
> @@ -1,56 +1,104 @@
> [...]
>    pname = "nyxt";
> -  inherit (sbclPackages.nyxt) version;
> +  version = "3.11.7";
>  
> -  src = sbclPackages.nyxt;
> +  src = fetchzip {
> +    url = "https://github.com/atlas-engineer/nyxt/releases/download/${finalAttrs.version}/nyxt-${finalAttrs.version}-source-with-submodules.tar.xz";
> +    hash = "sha256-3sp6x6fGndIQz8S32MEqaCDRg5Q08NDc9Vd5SL4FfYw=";

```suggestion
    hash = "sha256-mLf2dvnXYUwPEB3QkoB/O3m/e96t6ISUZNfh+y1ArX4=";
```
