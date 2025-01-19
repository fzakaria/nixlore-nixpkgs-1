From: "kagehisa" <kagehisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbip-ssh: init at 0-unstable-2024-10-09
Date: Sun, 19 Jan 2025 06:56:46 +0000
Message-ID: <374864.rc1921485670@nixpkgs.nixlore.dev>
In-Reply-To: <374864.rc1921285520@nixpkgs.nixlore.dev>
References: <374864@nixpkgs.nixlore.dev> <374864.rc1921285520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374864#discussion_r1921485670
X-GitHub-Login: kagehisa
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

Didn't know this existed, thank you for the suggestion. Hope I used it correct.
