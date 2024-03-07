From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Thu, 07 Mar 2024 17:43:00 +0000
Message-ID: <285264.rc1516577181@nixpkgs.nixlore.dev>
In-Reply-To: <285264.patch.9080c3655bf8@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev> <285264.patch.9080c3655bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#discussion_r1516577181
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -242,6 +253,14 @@ in lib.makeExtensible (self: ({
>      hash = "sha256-EtL6M0H5+0mFbFh+teVjm+0B+xmHoKwtBvigS5NMWoo=";
>    };
>  
> +  nix_2_20 = common {
> +    version = "2.20.4";
> +    hash = "sha256-Sv5VFPF5BAXkMWgekh0iH1SeqTF8VcCiW5nR6/AATrI=";
> +    patches = [
> +      ./2_20/CVE-2024-27297.patch

Should be `./patches/2_20`, right? DOesn't evaluate for me at least.
