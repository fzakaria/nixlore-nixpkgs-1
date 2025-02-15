From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Sat, 15 Feb 2025 00:26:58 +0000
Message-ID: <373287.rc1956946753@nixpkgs.nixlore.dev>
In-Reply-To: <373287.patch.6d7f6a92cc58@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev> <373287.patch.6d7f6a92cc58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#discussion_r1956946753
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -23,15 +23,36 @@ merging is handled.
> [...]
> +    : Whether the path must be in absolute (`true`), must not be absolute
> +      (`false`), or it doesn't matter (`null`)
> +
> +    **Behavior**
> +    - `pathWith { inStore = true; }` is equivalent to `pathInStore`
> +    - `pathWith { absolute = true; }` is equivalent to `path`
> +    - `pathWith { inStore = false; absolute = true; }` requires an absolute
> +      path that is not in the store. Useful password files that shouldn't be

Typo
