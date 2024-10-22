From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk: 1.3.0 -> 1.3.1
Date: Tue, 22 Oct 2024 16:39:24 +0000
Message-ID: <349891.rc1811060914@nixpkgs.nixlore.dev>
In-Reply-To: <349891.patch.2cf171f9fcee@nixpkgs.nixlore.dev>
References: <349891@nixpkgs.nixlore.dev> <349891.patch.2cf171f9fcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349891#discussion_r1811060914
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -178,6 +178,7 @@ rustPlatform.buildRustPackage rec {
>    env = {
>      SODIUM_USE_PKG_CONFIG = true;
>      ZSTD_SYS_USE_PKG_CONFIG = true;
> +    VCPKG_ROOT = "/homeless-shelter"; # Build error of "Couldn't find VCPKG_ROOT" on darwin

Could probably even pull this out until the darwin support is added.
