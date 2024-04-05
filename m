From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] buildGoModule: vendorHash fixes for proxyVendor and Go 1.22
Date: Fri, 05 Apr 2024 23:54:06 +0000
Message-ID: <301928.rc1554438758@nixpkgs.nixlore.dev>
In-Reply-To: <301928.rc1554432366@nixpkgs.nixlore.dev>
References: <301928@nixpkgs.nixlore.dev> <301928.rc1554432366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301928#discussion_r1554438758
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

I tried to look for documentation on the `env` attr, but couldn't find any. I think it's undocumented, which is really surprising.
I may have just missed because it's so hard to grep for, so I'll add it if anyone finds it.
