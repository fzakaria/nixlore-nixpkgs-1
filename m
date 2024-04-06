From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] buildGoModule: vendorHash fixes for proxyVendor and Go 1.22
Date: Sat, 06 Apr 2024 02:28:24 +0000
Message-ID: <301928.rc1554491206@nixpkgs.nixlore.dev>
In-Reply-To: <301928.rc1554432366@nixpkgs.nixlore.dev>
References: <301928@nixpkgs.nixlore.dev> <301928.rc1554432366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301928#discussion_r1554491206
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -142,6 +142,7 @@ Many attributes [controlling the build phase](#variables-controlling-the-build-p
>  - [`patchFlags`](#var-stdenv-patchFlags)
>  - [`postPatch`](#var-stdenv-postPatch)
>  - [`preBuild`](#var-stdenv-preBuild)
> +- `env`

i see, thank you for clarification. I was thinking about it wrong, `env` is the argument to `buildGoModule` which then gets passed to `stdenv.mkDerivation`
