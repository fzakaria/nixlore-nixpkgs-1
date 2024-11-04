From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Mon, 04 Nov 2024 09:03:43 +0000
Message-ID: <323256.rc1827399209@nixpkgs.nixlore.dev>
In-Reply-To: <323256.rc1827394381@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.rc1827394381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1827399209
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -1,97 +1,125 @@
> [...]
> +  makeFontsConf,
> +  makeWrapper,
> +  runCommand,
> +  rustPlatform,
> +  stdenv,
> +  zstd,
> +
> +  # Upstream build time dependencies

> Haha what does "upstream" means in this context :)?

Oh I'm sorry , I thought I was reviewing https://github.com/sile-typesetter/sile/pull/2081 .
