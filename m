From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Sun, 23 Mar 2025 04:18:15 +0000
Message-ID: <391455.rc2009007350@nixpkgs.nixlore.dev>
In-Reply-To: <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2009007350
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "vpkedit";
> +  version = "4.4.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/craftablescience/ppa/raw/refs/heads/main/debian/package-VPKEdit_${version}_amd64.deb";

```suggestion
    url = "https://github.com/craftablescience/ppa/raw/refs/heads/main/debian/package-VPKEdit_${finalAttrs.version}_amd64.deb";
```
