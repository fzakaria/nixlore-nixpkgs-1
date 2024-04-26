From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink-tool: init at 0-unstable-2020-06-10
Date: Fri, 26 Apr 2024 07:12:38 +0000
Message-ID: <262387.rc1580574940@nixpkgs.nixlore.dev>
In-Reply-To: <262387.rc1573804120@nixpkgs.nixlore.dev>
References: <262387@nixpkgs.nixlore.dev> <262387.rc1573804120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262387#discussion_r1580574940
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stlink-tool/package.nix b/pkgs/by-name/st/stlink-tool/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +, pkg-config
> +, fetchFromGitHub
> +, libusb1
> +}:
> +
> +# IMPORTANT: You need permissions to access the stlink usb devices.
> +# Add services.udev.packages = [ pkgs.stlink ] to your configuration.nix
> +stdenv.mkDerivation rec {

Done
