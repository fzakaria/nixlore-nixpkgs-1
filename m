From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 13:21:41 +0000
Message-ID: <320502.rc1661046536@nixpkgs.nixlore.dev>
In-Reply-To: <320502.patch.02e1e6f5819c@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev> <320502.patch.02e1e6f5819c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#discussion_r1661046536
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -1,40 +1,54 @@
> [...]
> -  version = "3.15.5";
> +  version = "4.0.0";
>  
>    src = fetchurl {
> -    url = "https://github.com/ablab/spades/releases/download/v${finalAttrs.version}/SPAdes-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-FVw2QNVx8uexmgUDHR/Q0ZvYLfeF04hw+5O9JBsSu/o=";
> +    url =
> +      "https://github.com/ablab/spades/releases/download/v${finalAttrs.version}/SPAdes-${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://github.com/ablab/spades/releases/download/v${finalAttrs.version}/SPAdes-${finalAttrs.version}.tar.gz";
```
I think you may be using the wrong version of `nixfmt`. Use `nixfmt-rfc-style`.

https://search.nixos.org/packages?channel=unstable&show=nixfmt-rfc-style&from=0&size=50&sort=relevance&type=packages&query=nixfmt
