From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: Build the Darwin app bundle
Date: Tue, 05 Nov 2024 17:08:15 +0000
Message-ID: <353773.rc1829721766@nixpkgs.nixlore.dev>
In-Reply-To: <353773.rc1829718841@nixpkgs.nixlore.dev>
References: <353773@nixpkgs.nixlore.dev> <353773.rc1829718841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353773#discussion_r1829721766
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -33,6 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
>          hash = "sha256-Ba7nbd0DxDHfNXXu9DLfnxTQTiJIQYSES9CP5Bfq4K0=";
>        };
>      })
> +    (fetchpatch {
> +      name = "fix-darwin-bundle-install-path.patch";
> +      url = "https://github.com/nba-emu/NanoBoyAdvance/commit/bd07a261141cd1f67b828d20f6d01a97adf91c16.patch";
> +      hash = "sha256-Nqz35PGfPBZ3Lg6szez4k3R/NkgObNndvbxY8JCY40Y";
> +    })

The PR has been merged so this is rather backporting a commit from master, but sure I can do that if needed.
