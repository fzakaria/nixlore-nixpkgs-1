From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delugia-code: init at v2404.23
Date: Thu, 13 Mar 2025 15:04:32 +0000
Message-ID: <389348.rc1993731451@nixpkgs.nixlore.dev>
In-Reply-To: <389348.patch.226872e2a4f8@nixpkgs.nixlore.dev>
References: <389348@nixpkgs.nixlore.dev> <389348.patch.226872e2a4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389348#discussion_r1993731451
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delugia-code/package.nix b/pkgs/by-name/de/delugia-code/package.nix
> @@ -0,0 +1,23 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "delugia-code";
> +  version = "v2404.23";

```suggestion
  version = "2404.23";
```
