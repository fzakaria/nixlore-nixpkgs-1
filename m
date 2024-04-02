From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Tue, 02 Apr 2024 23:21:28 +0000
Message-ID: <297294.rc1548734089@nixpkgs.nixlore.dev>
In-Reply-To: <297294.rc1540518726@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.rc1540518726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1548734089
X-GitHub-Login: genevieve-me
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

Hi, thanks for the review! This is all formatted with `nixfmt-rfc-style` in nixpkgs, I was under the impression that was what I should use?
