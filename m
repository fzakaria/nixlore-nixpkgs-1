From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink-tool: init at 0-unstable-2020-06-10
Date: Sun, 21 Apr 2024 15:04:33 +0000
Message-ID: <262387.rc1573804120@nixpkgs.nixlore.dev>
In-Reply-To: <262387.patch.91b83eeb5b02@nixpkgs.nixlore.dev>
References: <262387@nixpkgs.nixlore.dev> <262387.patch.91b83eeb5b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262387#discussion_r1573804120
X-GitHub-Login: wegank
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

```suggestion
stdenv.mkDerivation {
```

LGTM otherwise.
