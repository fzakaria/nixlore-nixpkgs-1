From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcmtk: update build flags, add patches
Date: Sun, 02 Mar 2025 19:22:26 +0000
Message-ID: <386215.rc1976697092@nixpkgs.nixlore.dev>
In-Reply-To: <386215.rc1976696865@nixpkgs.nixlore.dev>
References: <386215@nixpkgs.nixlore.dev> <386215.rc1976696865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386215#discussion_r1976697092
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcmtk/package.nix b/pkgs/by-name/dc/dcmtk/package.nix
> @@ -14,13 +15,51 @@
> [...]
>      hash = "sha256-mdI/YqM38WhnCbsylIlmqLLWC5/QR+a8Wn9CNcN7KXU=";
>    };
>  
> +  # The following patches are taken from the Debian package
> +  # See https://salsa.debian.org/med-team/dcmtk
> +  patches = [
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/med-team/dcmtk/-/raw/master/debian/patches/01_dcmtk_3.6.0-1.patch";

Very good remark, thanks! Going to make the changes.
