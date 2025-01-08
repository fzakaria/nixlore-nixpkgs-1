From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Wed, 08 Jan 2025 17:18:37 +0000
Message-ID: <345554.rc1907534172@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1907517325@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1907517325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1907534172
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simg2img/package.nix b/pkgs/by-name/si/simg2img/package.nix
> @@ -13,13 +19,42 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/anestisb/android-simg2img/commit/bfcfd2cc3e249c0a1e46d466c57b1dc5ee352291.patch";
> +      hash = "sha256-Ot5Uij/Je1gS0e9f5zP5+GPAIRl94vew87VMjd0J3ic=";
> +    })
> +    (fetchpatch {
> +      name = "PR-41-fix-calloc-argument-order-for-gcc-14-3.patch";
> +      url = "https://github.com/anestisb/android-simg2img/commit/4fcde3f0cebbc9466f1e73de04d82bc548dd1414.patch";
> +      hash = "sha256-h9fr5H6hfi9SqKK9T7dvHiLK3wRKnsxkczwS71Ubh/g=";
> +    })

When https://github.com/NixOS/nixpkgs/pull/372073 goes in, I'll drop it.

I feel great disturbance in the force, when for some review comments I get that I should use patches when they are available instead of `postPatch` commands. (sigh)
