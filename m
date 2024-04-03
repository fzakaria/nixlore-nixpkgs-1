From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Wed, 03 Apr 2024 12:08:12 +0000
Message-ID: <297294.rc1549607333@nixpkgs.nixlore.dev>
In-Reply-To: <297294.rc1540518726@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.rc1540518726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1549607333
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada-url/package.nix b/pkgs/by-name/ad/ada-url/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  cpm-cmake,
> +  simdjson,
> +  cmake,
> +  cxxopts,
> +}:

NobbZ said *both are (currently) correct* so it is fine to me
