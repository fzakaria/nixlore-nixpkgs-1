From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Thu, 17 Jul 2025 21:00:30 +0000
Message-ID: <368598.rc2214295687@nixpkgs.nixlore.dev>
In-Reply-To: <368598.patch.eb46cade2ea1@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev> <368598.patch.eb46cade2ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#discussion_r2214295687
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
> @@ -54,12 +61,9 @@ def generate_sources(assets, feature_version, out):
> [...]
>  
> -    return out
> -
> -
>  out = {}
>  for feature_version in feature_versions:
> -    # Default user-agenet is blocked by Azure WAF.
> +    # Default user-agent is blocked by Azure WAF.

This obviously could be in a separate PR.
