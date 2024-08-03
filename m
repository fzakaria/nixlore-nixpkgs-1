From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma: init at 124.1.16
Date: Sat, 03 Aug 2024 01:24:54 +0000
Message-ID: <326393.rc1702427515@nixpkgs.nixlore.dev>
In-Reply-To: <326393.patch.8c54ede9e92a@nixpkgs.nixlore.dev>
References: <326393@nixpkgs.nixlore.dev> <326393.patch.8c54ede9e92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326393#discussion_r1702427515
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figma/package.nix b/pkgs/by-name/fi/figma/package.nix
> @@ -0,0 +1,56 @@
> +{ lib
> +, unzip
> +, fetchurl
> +, stdenvNoCC
> +}:

(newer formatting, please apply `nixfmt`)
```suggestion
{
  lib,
  unzip,
  fetchurl,
  stdenvNoCC,
}:
```
