From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 01 Mar 2024 22:31:02 +0000
Message-ID: <287852.rc1509638394@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1509638394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +stdenv.mkDerivation (finalArgs: {
> +  pname = "factor-lang";
> +  version = "0.99";
> +
> +  src = fetchurl {
> +    url =
> +      "https://downloads.factorcode.org/releases/${finalArgs.version}/factor-src-${finalArgs.version}.zip";

```suggestion
    url = "https://downloads.factorcode.org/releases/${finalArgs.version}/factor-src-${finalArgs.version}.zip";
```
