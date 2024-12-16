From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Mon, 16 Dec 2024 20:57:43 +0000
Message-ID: <365695.rc1887578119@nixpkgs.nixlore.dev>
In-Reply-To: <365695.patch.a22391614af8@nixpkgs.nixlore.dev>
References: <365695@nixpkgs.nixlore.dev> <365695.patch.a22391614af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365695#discussion_r1887578119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -13,39 +13,43 @@
> [...]
>    ];
>  
>    # https://github.com/etal/cnvkit/issues/815
>    passthru.skipBulkUpdate = true;
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Probabilistic and graphical models for Python, implemented in cython for speed";

```suggestion
  meta = {
    changelog = "https://github.com/jmschrei/pomegranate/releases/tag/${src.tag}";
    description = "Probabilistic and graphical models for Python, implemented in cython for speed";
```
