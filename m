From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-moegirl: init at 20250609
Date: Sun, 10 Nov 2024 08:22:39 +0000
Message-ID: <354930.rc1835620116@nixpkgs.nixlore.dev>
In-Reply-To: <354930.patch.371aac4241b7@nixpkgs.nixlore.dev>
References: <354930@nixpkgs.nixlore.dev> <354930.patch.371aac4241b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354930#discussion_r1835620116
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-moegirl/package.nix b/pkgs/by-name/ri/rime-moegirl/package.nix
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
