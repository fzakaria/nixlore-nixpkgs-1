From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sangyo_ttf: init at 20250205
Date: Fri, 23 May 2025 22:24:36 +0000
Message-ID: <410329.rc2105487852@nixpkgs.nixlore.dev>
In-Reply-To: <410329.patch.1437112e2713@nixpkgs.nixlore.dev>
References: <410329@nixpkgs.nixlore.dev> <410329.patch.1437112e2713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410329#discussion_r2105487852
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sangyo_ttf/package.nix b/pkgs/by-name/sa/sangyo_ttf/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  unzip,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation {
```
