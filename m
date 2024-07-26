From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse_m908: init at 3.4
Date: Fri, 26 Jul 2024 21:35:54 +0000
Message-ID: <326060.rc1693625396@nixpkgs.nixlore.dev>
In-Reply-To: <326060.patch.0c9432431565@nixpkgs.nixlore.dev>
References: <326060@nixpkgs.nixlore.dev> <326060.patch.0c9432431565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326060#discussion_r1693625396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse_m908/package.nix b/pkgs/by-name/mo/mouse_m908/package.nix
> @@ -0,0 +1,49 @@
> +{ stdenv
> +, lib
> +, libusb1
> +, installShellFiles
> +, fetchFromGitHub
> +, pkg-config
> +}: stdenv.mkDerivation (finalAttrs: {
> +  name = "mouse_m908";

This should be pname #330275
