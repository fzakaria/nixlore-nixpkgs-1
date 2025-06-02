From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Mon, 02 Jun 2025 11:48:55 +0000
Message-ID: <394294.rc2120911239@nixpkgs.nixlore.dev>
In-Reply-To: <394294.rc2115837283@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev> <394294.rc2115837283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#discussion_r2120911239
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -38,6 +38,34 @@ let
> [...]
> +    stdenv.targetPlatform.config
> +    "aarch64-unknown-linux-gnu"
> +    "alpha-unknown-linux-gnu"
> +    "arm-unknown-linux-gnu"
> +    "avr-unknown-linux-gnu"
> +    "cris-unknown-linux-gnu"
> +    "hppa-unknown-linux-gnu"
> +    "i386-unknown-linux-gnu"

@emilazy WDYT?
