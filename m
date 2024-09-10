From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gcc:_gcc=5F13_=E2=86=92_gcc=5F14?=
Date: Tue, 10 Sep 2024 14:39:06 +0000
Message-ID: <340612.rc1752120579@nixpkgs.nixlore.dev>
In-Reply-To: <340612.patch.67222d4174ab@nixpkgs.nixlore.dev>
References: <340612@nixpkgs.nixlore.dev> <340612.patch.67222d4174ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340612#discussion_r1752120579
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -115,6 +115,12 @@ buildPythonPackage rec {
>        "test_hinting_data"
>        "test_waterfallplot"
>      ]
> +    ++ lib.optionals (stdenv.cc.isGNU) [
> +      # broke in the gcc 13 → 14 update

unicode alert ⚠️ (it's fine)
