From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] wps-fonts: add new font package for WPS Office
Date: Fri, 19 Apr 2024 12:14:43 +0000
Message-ID: <302040.rc1572278236@nixpkgs.nixlore.dev>
In-Reply-To: <302040.patch.738fe3c1d496@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev> <302040.patch.738fe3c1d496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040#discussion_r1572278236
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttf-wps-fonts/package.nix b/pkgs/by-name/tt/ttf-wps-fonts/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation {
```
