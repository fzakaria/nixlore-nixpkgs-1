From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Mon, 19 Feb 2024 01:10:04 +0000
Message-ID: <288857.rc1493903447@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1493852905@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1493852905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1493903447
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -137,8 +169,43 @@ let
> [...]
> +      repo = "xla";
> +      # Update this according to https://github.com/google/jax/blob/jaxlib-v${version}/third_party/xla/workspace.bzl.
> +      rev = "12eee889e1f2ad41e27d7b0e970cb92d282d3ec5";
> +      hash = "sha256-68kjjgwYjRlcT0TVJo9BN6s+WTkdu5UMJqQcfHpBT90=";
> +    };
> +
> +    patches = [
> +      # See https://github.com/google/jax/issues/19814#issuecomment-1945141259.

done in 833baeb
