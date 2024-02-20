From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Tue, 20 Feb 2024 21:22:59 +0000
Message-ID: <285264.rc1496531089@nixpkgs.nixlore.dev>
In-Reply-To: <285264.rc1496173274@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev> <285264.rc1496173274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#discussion_r1496531089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -242,6 +253,19 @@ in lib.makeExtensible (self: ({
>      hash = "sha256-EtL6M0H5+0mFbFh+teVjm+0B+xmHoKwtBvigS5NMWoo=";
>    };
>  
> +  nix_2_20 = common {
> +    version = "2.20.2";
> +    hash = "sha256-avydDtF3k+FfBMh60TIVqoqPy0mjqwjZnw1gFba+7T0=";
> +    patches = [

we can fetch the patch and when I am not doing a typo, the tests should succeed.
