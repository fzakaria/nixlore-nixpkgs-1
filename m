From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fetchPypiLegacy: init PyPi legacy API fetcher
Date: Sat, 11 Nov 2023 23:32:59 +0000
Message-ID: <266853.rc1390300918@nixpkgs.nixlore.dev>
In-Reply-To: <266853@nixpkgs.nixlore.dev>
References: <266853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266853#discussion_r1390300918
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, lib
> +, python3
> +}:
> +{
> +  # package name
> +  pname,
> +  # Package index
> +  url ? null,

This is redundant since there's already a `urls` argument.
