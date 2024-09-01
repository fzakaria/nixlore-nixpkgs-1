From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Color transformation language init
Date: Sun, 01 Sep 2024 00:23:56 +0000
Message-ID: <338697.rc1739938891@nixpkgs.nixlore.dev>
In-Reply-To: <338697.r2274158027@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev> <338697.r2274158027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697#discussion_r1739938891
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-transformation-language/default.nix b/pkgs/by-name/co/color-transformation-language/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ilmbase
> +    openexr_3
> +    libtiff
> +    aces-container
> +  ];
> +
> +  meta = {
> +    description = "The Color Transformation Language (CTL";

```suggestion
    description = "Programming language for digital color management";
```
