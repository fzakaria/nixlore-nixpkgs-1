From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_{3,20}: update patch versions
Date: Wed, 24 Apr 2024 15:34:17 +0000
Message-ID: <296709.rc1578097617@nixpkgs.nixlore.dev>
In-Reply-To: <296709.patch.cbb8cd19a0c0@nixpkgs.nixlore.dev>
References: <296709@nixpkgs.nixlore.dev> <296709.patch.cbb8cd19a0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296709#discussion_r1578097617
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/patches/2_3/CVE-2024-27297.patch b/pkgs/tools/package-management/nix/patches/2_3/CVE-2024-27297.patch
> @@ -1,375 +0,0 @@
> [...]
> -     tests.setuid = pkgs.lib.genAttrs
> -       ["i686-linux" "x86_64-linux"]
> -       (system:
> -diff --git a/tests/nixos/ca-fd-leak/default.nix b/tests/nixos/ca-fd-leak/default.nix
> -new file mode 100644
> -index 000000000..c252caa4d
> ---- /dev/null
> -+++ b/tests/nixos/ca-fd-leak/default.nix

`tests/nixos` isn't used in the package build, so those files could be omitted from the patch.
