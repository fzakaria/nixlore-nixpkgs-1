From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zstd: migrate to pyproject
Date: Fri, 11 Dec 2026 22:12:19 +0000
Message-ID: <531451.rc4894599812@nixpkgs.nixlore.dev>
In-Reply-To: <531451.patch.ff219f349877@nixpkgs.nixlore.dev>
References: <531451@nixpkgs.nixlore.dev> <531451.patch.ff219f349877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531451#discussion_r4894599812
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211221219.Pmj20OxFFYAF02IUkZeQuXnkmES2OX_7vW-ct-IveU8@z>

> diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
> @@ -3,18 +3,21 @@
> [...]
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "zstd";
>    version = "1.5.7.3";
> -  format = "setuptools";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;

```suggestion
```
redundant now
