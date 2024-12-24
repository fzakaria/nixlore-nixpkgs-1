From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Tue, 24 Dec 2024 18:06:26 +0000
Message-ID: <366956.rc1896904100@nixpkgs.nixlore.dev>
In-Reply-To: <366956.patch.65a9113bfea1@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev> <366956.patch.65a9113bfea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#discussion_r1896904100
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  undmg,
> +  lib,
> +}:
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "thorium";
> +  version = "M126.0.6478.231";

The `version` attribute of a package *must* start with a digit.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

```suggestion
  version = "126.0.6478.231";
```
