From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-disk: init 2.3.2
Date: Mon, 17 Feb 2025 13:59:40 +0000
Message-ID: <382799.rc1958288427@nixpkgs.nixlore.dev>
In-Reply-To: <382799@nixpkgs.nixlore.dev>
References: <382799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382799#discussion_r1958288427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-disk-manager/package.nix b/pkgs/by-name/ni/nix-disk-manager/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  autoPubspecLock = ./pubspec.lock;
> +
> +  buildInputs = [
> +    flutter
> +    dart
> +    zlib
> +    gtk3
> +    pkg-config

pkg-config goes into nativeBuildInputs
