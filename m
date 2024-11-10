From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-zhwiki: init at 20240909
Date: Sun, 10 Nov 2024 08:23:06 +0000
Message-ID: <354931.rc1835620206@nixpkgs.nixlore.dev>
In-Reply-To: <354931.patch.fd214590b6ac@nixpkgs.nixlore.dev>
References: <354931@nixpkgs.nixlore.dev> <354931.patch.fd214590b6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354931#discussion_r1835620206
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-zhwiki/package.nix b/pkgs/by-name/ri/rime-zhwiki/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  fetchurl,
> +  stdenvNoCC,
> +  lib,
> +}:
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation {
```
