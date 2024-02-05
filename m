From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-espflash: rename to espflash
Date: Mon, 05 Feb 2024 01:45:06 +0000
Message-ID: <286386.rc1477557307@nixpkgs.nixlore.dev>
In-Reply-To: <286386.patch.5d2447e1c05a@nixpkgs.nixlore.dev>
References: <286386@nixpkgs.nixlore.dev> <286386.patch.5d2447e1c05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286386#discussion_r1477557307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-espflash/default.nix b/pkgs/development/tools/rust/cargo-espflash/default.nix
> @@ -43,6 +43,8 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "Serial flasher utility for Espressif SoCs and modules based on esptool.py";
>      homepage = "https://github.com/esp-rs/cargo-espflash";

```suggestion
    homepage = "https://github.com/esp-rs/espflash";
```
because the old one 404s.
