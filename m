From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: 0.84.0 -> 0.85.0
Date: Thu, 14 Mar 2024 06:48:04 +0000
Message-ID: <293370.rc1524314385@nixpkgs.nixlore.dev>
In-Reply-To: <293370.patch.d31b2139c650@nixpkgs.nixlore.dev>
References: <293370@nixpkgs.nixlore.dev> <293370.patch.d31b2139c650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293370#discussion_r1524314385
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -99,7 +99,7 @@ stdenv.mkDerivation {
>          "sdk-ia32" = "sha256-uy6WZuA5b79yACSe3wiKiEeMb6K/z84cSeQDrKFUUdE=";
>          "sdk-x64" = "sha256-xI/YMHg5RWYh9XCLskSkuDwemH77U43Fzb8C9+fS9wE=";
>          "ia32" = "sha256-Sc9geGuwl9TIdLrKr97Wz2h4S+AEgP3DAd12Toyk7b8=";

These needs to be upgraded as well.
