From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: 0.6.0 -> 0.7.1
Date: Fri, 28 Feb 2025 21:05:22 +0000
Message-ID: <385875.rc1976008849@nixpkgs.nixlore.dev>
In-Reply-To: <385875.patch.2f53307606dc@nixpkgs.nixlore.dev>
References: <385875@nixpkgs.nixlore.dev> <385875.patch.2f53307606dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385875#discussion_r1976008849
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -4,20 +4,20 @@
> [...]
> -  version = "0.6.0";
> +  version = "0.7.1";
>    lovelyInjector = fetchFromGitHub {
>      owner = "vgskye";
>      repo = "lovely-injector";
> -    rev = "3224915f4d47b557c34b5012797cf92d4cc629af";
> -    hash = "sha256-fzkuuu6pmvqeJa7qlX8jhtCLC4oYRLUm1hqHTRiYEX8=";
> +    rev = "5dde1ff2647683d3c7fed748146720c30cc69826";

```suggestion
    tag = "v${version}";
```
Upstream tags releases
