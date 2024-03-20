From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Wed, 20 Mar 2024 09:52:29 +0000
Message-ID: <287846.rc1531782808@nixpkgs.nixlore.dev>
In-Reply-To: <287846.rc1531173834@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev> <287846.rc1531173834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#discussion_r1531782808
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +let stdenv' = stdenv; in
> +let stdenv =
> +      if stdenv'.cc.cc.isGNU or false && lib.versionAtLeast stdenv'.cc.cc.version "13.0"
> +      then gcc12Stdenv
> +      else stdenv';
> +in
> +

> I have a good machine for building things so let me know if you want me to test something

Thanks for the offer. I have 128 GB of RAM now as well, and that's enough for me to build ROCm now.
