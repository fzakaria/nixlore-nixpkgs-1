From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] veracrypt: 1.26.7 -> 1.26.15
Date: Sat, 28 Sep 2024 21:54:19 +0000
Message-ID: <344488.rc1779805651@nixpkgs.nixlore.dev>
In-Reply-To: <344488.patch.3f03d48cd36c@nixpkgs.nixlore.dev>
References: <344488@nixpkgs.nixlore.dev> <344488.patch.3f03d48cd36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344488#discussion_r1779805651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "veracrypt";
> +  version = "1.26.15";
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/veracrypt/trunk/${lib.toLower finalAttrs.version}/+download/VeraCrypt_${finalAttrs.version}_Source.tar.bz2";

```suggestion
    url = "https://launchpad.net/veracrypt/trunk/${finalAttrs.version}/+download/VeraCrypt_${finalAttrs.version}_Source.tar.bz2";
```
