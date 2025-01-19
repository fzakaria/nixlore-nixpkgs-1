From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbip-ssh: init at 0-unstable-2024-10-09
Date: Sun, 19 Jan 2025 00:03:47 +0000
Message-ID: <374864.rc1921285520@nixpkgs.nixlore.dev>
In-Reply-To: <374864.patch.2773177fdfa6@nixpkgs.nixlore.dev>
References: <374864@nixpkgs.nixlore.dev> <374864.patch.2773177fdfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374864#discussion_r1921285520
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbip-ssh/package.nix b/pkgs/by-name/us/usbip-ssh/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  perl,
> +  openssh,
> +}:
> +
> +stdenv.mkDerivation rec {

use finalAttrs pattern
