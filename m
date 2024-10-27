From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lora: init at v3.005
Date: Sun, 27 Oct 2024 22:24:34 +0000
Message-ID: <350536.rc1818195237@nixpkgs.nixlore.dev>
In-Reply-To: <350536.patch.ffdf1ac76d44@nixpkgs.nixlore.dev>
References: <350536@nixpkgs.nixlore.dev> <350536.patch.ffdf1ac76d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350536#discussion_r1818195237
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lora/package.nix b/pkgs/by-name/lo/lora/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
- #315337
- https://nix.dev/guides/best-practices#recursive-attribute-set-rec
