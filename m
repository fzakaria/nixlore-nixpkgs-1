From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Sun, 03 Nov 2024 13:48:11 +0000
Message-ID: <323256.rc1826986862@nixpkgs.nixlore.dev>
In-Reply-To: <323256.rc1660006754@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.rc1660006754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1826986862
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -1,27 +1,29 @@
>  { lib
>  , stdenv
>  , darwin
> -, fetchurl
> +, fetchurl, zstd
>  , makeWrapper
>  , pkg-config
> -, poppler_utils

I have added some comments to the dependency lists marking logical groups, then sorted them alphabetically in each group. I've also reformatted the whole thing with `nixfmt-rfc-style`, and then separately bumped the version. That should make the version bump related changes much easier to review.

Sorry about the delay, life just got a bit chaotic to put it mildly.
