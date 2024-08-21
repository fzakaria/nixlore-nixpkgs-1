From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:00:00 +0000
Message-ID: <328849.rc1724147945@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724147945
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrc/package.nix b/pkgs/by-name/mr/mrc/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  cmake,
> +  pkg-config,
> +  libmcfp
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mrc";
> +  # 1.3.11 & later does not build, see https://github.com/mhekkel/mrc/issues/16
> +  version = "1.3.10";

https://github.com/mhekkel/mrc/issues/16#issuecomment-2242379116
