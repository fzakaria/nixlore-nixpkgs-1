From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Wed, 13 Nov 2024 06:22:11 +0000
Message-ID: <353490.rc1839528210@nixpkgs.nixlore.dev>
In-Reply-To: <353490.rc1837258063@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev> <353490.rc1837258063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#discussion_r1839528210
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/stdenv.sh b/pkgs/stdenv/generic/stdenv.sh
> @@ -0,0 +1,63 @@
> [...]
> +# shellcheck source=../../build-support/setup-hooks/prune-libtool-files.sh
> +. /dev/null
> +# shellcheck source=../../build-support/setup-hooks/reproducible-builds.sh
> +. /dev/null
> +# shellcheck source=../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
> +. /dev/null
> +# shellcheck source=../../build-support/setup-hooks/strip.sh
> +. /dev/null

Oops! I didn't notice that `.shellcheckrc`.
