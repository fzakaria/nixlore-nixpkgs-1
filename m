From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] buildGoModule: vendorHash fixes for proxyVendor and Go 1.22
Date: Sun, 14 Apr 2024 05:28:54 +0000
Message-ID: <301928.rc1564476053@nixpkgs.nixlore.dev>
In-Reply-To: <301928.rc1563942299@nixpkgs.nixlore.dev>
References: <301928@nixpkgs.nixlore.dev> <301928.rc1563942299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301928#discussion_r1564476053
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -142,6 +142,7 @@ Many attributes [controlling the build phase](#variables-controlling-the-build-p
>  - [`patchFlags`](#var-stdenv-patchFlags)
>  - [`postPatch`](#var-stdenv-postPatch)
>  - [`preBuild`](#var-stdenv-preBuild)
> +- `env`

You do have a point, the other attrs are mostly self-explanatory while `env` might be a bit confusing as to why it's needed.
I added a short sentence to mention `GOWORK`.
