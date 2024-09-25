From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: 0.40 -> 0.41
Date: Wed, 25 Sep 2024 19:45:56 +0000
Message-ID: <344501.rc1775908695@nixpkgs.nixlore.dev>
In-Reply-To: <344501.patch.9ae5068b42af@nixpkgs.nixlore.dev>
References: <344501@nixpkgs.nixlore.dev> <344501.patch.9ae5068b42af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344501#discussion_r1775908695
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
> @@ -17,11 +17,11 @@ let
>    ];
>    version = "0.40.0";
>    cli = fetchurl {
> -    url = "https://storage.googleapis.com/caido-releases/v${version}/caido-cli-v${version}-linux-x86_64.tar.gz";
> +    url = "https://caido.download/releases/v${version}/caido-cli-v${version}-linux-x86_64.tar.gz";
>      hash = "sha256-G8sg+3Cp9QkSiiZ810z4jCfGvEJUFLorKT0JmHrO6Ao=";

```suggestion
    hash = "sha256-aQhax0efp5L3JNqGsOWsoO6z5pVVc/rxlz+5mvZoPNU=";
```
