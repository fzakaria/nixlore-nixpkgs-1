From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-io-cli: init at 4.0.2
Date: Fri, 19 Jul 2024 21:40:16 +0000
Message-ID: <327613.rc1685018042@nixpkgs.nixlore.dev>
In-Reply-To: <327613.patch.c58f4c176772@nixpkgs.nixlore.dev>
References: <327613@nixpkgs.nixlore.dev> <327613.patch.c58f4c176772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327613#discussion_r1685018042
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-io-cli/package.nix b/pkgs/by-name/cr/crates-io-cli/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  openssl,

```suggestion
  openssl,
  curl,
  stdenv,
  darwin,
```
