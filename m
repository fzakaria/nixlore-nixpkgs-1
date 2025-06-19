From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackmagic-desktop-video: 14.4.1 -> 15.0, add updateScript
Date: Thu, 19 Jun 2025 12:49:34 +0000
Message-ID: <418135.rc2156952454@nixpkgs.nixlore.dev>
In-Reply-To: <418135.patch.fc34ce8f3352@nixpkgs.nixlore.dev>
References: <418135@nixpkgs.nixlore.dev> <418135.patch.fc34ce8f3352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418135#discussion_r2156952454
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -1,17 +1,23 @@
> [...]
>  }:
> +let
> +  version = "14.4.1";
> +in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "blackmagic-desktop-video";
> -  version = "14.4.1a4";
> +  inherit version;

```suggestion
  version = "14.4.1a4";
```
