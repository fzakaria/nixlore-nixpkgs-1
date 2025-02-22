From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pen: init at 0.34.1
Date: Sat, 22 Feb 2025 23:38:17 +0000
Message-ID: <383640.rc1966625566@nixpkgs.nixlore.dev>
In-Reply-To: <383640.rc1966624841@nixpkgs.nixlore.dev>
References: <383640@nixpkgs.nixlore.dev> <383640.rc1966624841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383640#discussion_r1966625566
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pen/package.nix b/pkgs/by-name/pe/pen/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pen";
> +  version = "0.34.1";
> +
> +  src = fetchzip {
> +    url = "https://siag.nu/pub/pen/pen-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-dBxqjLeRNhPgftZ3IYBh97FwkdX3Bp0Iu37HGTuYhYY=";
> +  };

I bet the url isn't stable and one of just doesn't have the new cached file
