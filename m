From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pen: init at 0.34.1
Date: Sat, 22 Feb 2025 23:31:12 +0000
Message-ID: <383640.rc1966624841@nixpkgs.nixlore.dev>
In-Reply-To: <383640.patch.178b54e77862@nixpkgs.nixlore.dev>
References: <383640@nixpkgs.nixlore.dev> <383640.patch.178b54e77862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383640#discussion_r1966624841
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

```
error: hash mismatch in fixed-output derivation '/nix/store/w549wdk842ygss5zc76dr0y08wcb83y2-source.drv':
         specified: sha256-dBxqjLeRNhPgftZ3IYBh97FwkdX3Bp0Iu37HGTuYhYY=
            got:    sha256-XNHUUGPv0Tf04pLKQo5j4W0XegP8KOiwdyyr8fko6vs=
error: 1 dependencies of derivation '/nix/store/c2fzfk6iq5r94nhvspl4an2ab8gy935v-pen-0.34.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/df32cwzkn4ydr0jljfd56nq7zz2abzrl-review-shell.drv' failed to build
```
something tells me this isn't a stable url
