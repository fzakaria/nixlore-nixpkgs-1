From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Tue, 27 Aug 2024 20:07:00 +0000
Message-ID: <337781.rc1733451462@nixpkgs.nixlore.dev>
In-Reply-To: <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev> <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#discussion_r1733451462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  wayland,
> +  libGL,
> +  gnumake42,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "servo";
> +  version = "unstable-2024-08-09";

Please read https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming. The commit message also has to be fixed.
