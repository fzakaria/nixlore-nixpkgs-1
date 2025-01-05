From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-bazel-package: added rm of extra local folders for toolchain configuration in latest bazel versions.
Date: Sun, 05 Jan 2025 22:41:12 +0000
Message-ID: <370242.rc1903353393@nixpkgs.nixlore.dev>
In-Reply-To: <370242.patch.e0ae3c261617@nixpkgs.nixlore.dev>
References: <370242@nixpkgs.nixlore.dev> <370242.patch.e0ae3c261617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370242#discussion_r1903353393
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
> @@ -41,7 +41,7 @@ buildBazelPackage rec {
>      hash =
>        {
>          aarch64-linux = "sha256-8pLgn67kwVNdqhUXYsdi7OsArCZZmW55UPzUBlIyBbk=";

Compiled on a Pi5: The aarch64-linux hash is now `sha256-M6LMaqPli71YvJS/4iwvowCyVaf+qe8WSICR3CgdU34=`
