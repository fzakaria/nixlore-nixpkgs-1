From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: apply AUR patch that fixes build on GCC 13
Date: Mon, 05 Feb 2024 17:10:37 +0000
Message-ID: <283791.rc1478596974@nixpkgs.nixlore.dev>
In-Reply-To: <283791.rc1474758063@nixpkgs.nixlore.dev>
References: <283791@nixpkgs.nixlore.dev> <283791.rc1474758063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283791#discussion_r1478596974
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -31,6 +31,11 @@ stdenv.mkDerivation {
>        url = "https://aur.archlinux.org/cgit/aur.git/plain/failing_tests.patch?h=arc_unpacker-git&id=bda1ad9f69e6802e703b2e6913d71a36d76cfef9";
>        hash = "sha256-bClACsf/+SktyLAPtt7EcSqprkw8JVIi1ZLpcJcv9IE=";
>      })
> +    (fetchpatch {
> +      name = "include_cstdint.patch";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/include_cstdint.patch?h=arc_unpacker-git";

Sorry for the delay; I've squashed the change into the original commit. Thanks! :)
