From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Sat, 23 Nov 2024 10:21:27 +0000
Message-ID: <309096.rc1855166312@nixpkgs.nixlore.dev>
In-Reply-To: <309096.patch.45641b910784@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.patch.45641b910784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1855166312
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  gnugrep,
> +  coreutils,
> +  ghostscript,
> +  file,
> +  pkgsi686Linux,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

This should use the `finalAttrs` pattern instead of `rec`.
