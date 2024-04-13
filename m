From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] buildGoModule: vendorHash fixes for proxyVendor and Go 1.22
Date: Sat, 13 Apr 2024 10:36:11 +0000
Message-ID: <301928.rc1563942299@nixpkgs.nixlore.dev>
In-Reply-To: <301928.patch.3e28bdc6786c@nixpkgs.nixlore.dev>
References: <301928@nixpkgs.nixlore.dev> <301928.patch.3e28bdc6786c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301928#discussion_r1563942299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -142,6 +142,7 @@ Many attributes [controlling the build phase](#variables-controlling-the-build-p
>  - [`patchFlags`](#var-stdenv-patchFlags)
>  - [`postPatch`](#var-stdenv-postPatch)
>  - [`preBuild`](#var-stdenv-preBuild)
> +- `env`

I think we should add at least a sentence here to explain things
