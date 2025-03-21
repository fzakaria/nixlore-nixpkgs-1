From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build on 32-bit LFS platforms
Date: Fri, 21 Mar 2025 04:43:36 +0000
Message-ID: <391728.rc2006839710@nixpkgs.nixlore.dev>
In-Reply-To: <391728.patch.3bf802162e2a@nixpkgs.nixlore.dev>
References: <391728@nixpkgs.nixlore.dev> <391728.patch.3bf802162e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391728#discussion_r2006839710
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
> @@ -57,6 +57,9 @@ stdenv.mkDerivation (
>          url = "https://git.yoctoproject.org/meta-selinux/plain/recipes-security/selinux/libselinux/0003-libselinux-restore-drop-the-obsolete-LSF-transitiona.patch?id=62b9c816a5000dc01b28e78213bde26b58cbca9d";
>          hash = "sha256-RiEUibLVzfiRU6N/J187Cs1iPAih87gCZrlyRVI2abU=";
>        })
> +
> +      # fix build on 32-bit LFS platforms (1st commit of https://github.com/SELinuxProject/selinux/pull/464)
> +      ./fix-build-32bit-lfs.patch

```suggestion

      # PR: https://github.com/SELinuxProject/selinux/pull/464
      # Fix build on 32-bit LFS platforms
      ./fix-build-32bit-lfs.patch
```
