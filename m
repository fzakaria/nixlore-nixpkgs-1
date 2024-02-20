From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Tue, 20 Feb 2024 16:56:29 +0000
Message-ID: <285264.rc1496173274@nixpkgs.nixlore.dev>
In-Reply-To: <285264.patch.9080c3655bf8@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev> <285264.patch.9080c3655bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#discussion_r1496173274
X-GitHub-Login: alois31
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

What about the read-only regression fix (https://github.com/NixOS/nix/issues/10040)?
