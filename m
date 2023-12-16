From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:25:46 +0000
Message-ID: <272380.rc1428607608@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428607608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,137 @@
> [...]
> +  is the package name
> +- `pname` - an alias for `attrPath`, for convenience. This should only
> +  be used when `attrPath` matches `pname`
> +- `code` - allows you to completely override the Nix code used to
> +  evaluate the package (only relevant for downstream, non-nixpkgs
> +  projects)
> +- `attrOverrides` - allows you to override certain attributes of the
> +  derivation that will be used for copying the source from

I would expect that override allows me to overwrite certain aspects and overrideAttrs everything.
