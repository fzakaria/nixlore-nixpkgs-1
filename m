From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Color transformation language init
Date: Sun, 01 Sep 2024 20:50:04 +0000
Message-ID: <338697.rc1740192154@nixpkgs.nixlore.dev>
In-Reply-To: <338697.patch.7ae28b00b62e@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev> <338697.patch.7ae28b00b62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697#discussion_r1740192154
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-transformation-language/package.nix b/pkgs/by-name/co/color-transformation-language/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ilmbase
> +    openexr_3
> +    libtiff
> +    aces-container
> +  ];
> +
> +  meta = {
> +    description = "Programming language for digital color management.";

```suggestion
    description = "Programming language for digital color management";
```

description shouldn't end in period
