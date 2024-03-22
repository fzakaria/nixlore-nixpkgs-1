From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add: bdt (boring data tool)
Date: Fri, 22 Mar 2024 22:29:20 +0000
Message-ID: <297786.rc1536279978@nixpkgs.nixlore.dev>
In-Reply-To: <297786.r1955885857@nixpkgs.nixlore.dev>
References: <297786@nixpkgs.nixlore.dev> <297786.r1955885857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297786#discussion_r1536279978
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bdt/default.nix b/pkgs/applications/misc/bdt/default.nix
> @@ -0,0 +1,21 @@
> +{ pkgs ? import <nixpkgs> { }, lib ? pkgs.lib }:
> +pkgs.rustPlatform.buildRustPackage rec {
> +  pname = "bdt";
> +  version = "0.18.0";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "datafusion-contrib";
> +    repo = pname;

```suggestion
    repo = "bdt";
```

reusing pname here is discouraged
