From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpwnr: init at untable-2023-12-30, pixelpwner-server: init at 2024-03-13
Date: Tue, 04 Jun 2024 14:36:18 +0000
Message-ID: <314867.rc1626133006@nixpkgs.nixlore.dev>
In-Reply-To: <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
References: <314867@nixpkgs.nixlore.dev> <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314867#discussion_r1626133006
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelpwnr/package.nix b/pkgs/by-name/pi/pixelpwnr/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "pixelpwnr";
> +  version = "unstable-2023-12-30";

According to the [nixpkgs' package naming conventions](https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming) the version should be as follows:


```suggestion
  version = "0-unstable-2023-12-30";
```
