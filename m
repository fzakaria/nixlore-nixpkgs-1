From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maxima: 5.46.0 -> 5.47.0, add patch for CVE-2024-34490
Date: Mon, 22 Jul 2024 17:59:56 +0000
Message-ID: <329007.rc1686931376@nixpkgs.nixlore.dev>
In-Reply-To: <329007.rc1686018251@nixpkgs.nixlore.dev>
References: <329007@nixpkgs.nixlore.dev> <329007.rc1686018251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329007#discussion_r1686931376
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
> @@ -79,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/maxima/patches/undoing_true_false_printing_patch.patch";
>        sha256 = "0fvi3rcjv6743sqsbgdzazy9jb6r1p1yq63zyj9fx42wd1hgf7yx";
>      })
> +

I've put one in the header of the patch so it's self-describing
