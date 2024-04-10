From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixel-code: init at 2.1
Date: Wed, 10 Apr 2024 12:04:50 +0000
Message-ID: <295147.rc1559319523@nixpkgs.nixlore.dev>
In-Reply-To: <295147.patch.ac9f9e7eec1c@nixpkgs.nixlore.dev>
References: <295147@nixpkgs.nixlore.dev> <295147.patch.ac9f9e7eec1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295147#discussion_r1559319523
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixel-code/package.nix b/pkgs/by-name/pi/pixel-code/package.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
