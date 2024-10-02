From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_46_=E2=86=92_47?=
Date: Wed, 02 Oct 2024 14:39:18 +0000
Message-ID: <333911.rc1784656186@nixpkgs.nixlore.dev>
In-Reply-To: <333911.patch.c0a9799ad117@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev> <333911.patch.c0a9799ad117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911#discussion_r1784656186
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsearch/package.nix b/pkgs/by-name/lo/localsearch/package.nix
> @@ -121,11 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonFlags = [
>      # TODO: tests do not like our sandbox
>      "-Dfunctional_tests=false"
> -
> -    # libgrss is unmaintained and has no new releases since 2015, and an open
> -    # security issue since then. Despite a patch now being availab, we're opting

Typo here (should be available instead of availab)
