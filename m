From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-bazel-package: added rm of extra local folders for toolchain configuration in latest bazel versions.
Date: Sun, 05 Jan 2025 22:41:43 +0000
Message-ID: <370242.rc1903353506@nixpkgs.nixlore.dev>
In-Reply-To: <370242.patch.2567fe09866a@nixpkgs.nixlore.dev>
References: <370242@nixpkgs.nixlore.dev> <370242.patch.2567fe09866a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370242#discussion_r1903353506
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
> @@ -39,7 +39,7 @@ buildBazelPackage rec {
>      hash =
>        {
>          aarch64-linux = "sha256-F4fYZfdCmDzJRR+z1rCLsculP9y9B8H8WHNQbFZEv+s=";

the aarch64-linux for this one is `sha256-Ksae4VC2FbkW79N5EGn/rTdj+GFKQsZCdi4LPfnzV7Y=`
