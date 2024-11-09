From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: init at 1.8.1
Date: Sat, 09 Nov 2024 13:36:42 +0000
Message-ID: <348118.rc1835367673@nixpkgs.nixlore.dev>
In-Reply-To: <348118.patch.4e23975dafc6@nixpkgs.nixlore.dev>
References: <348118@nixpkgs.nixlore.dev> <348118.patch.4e23975dafc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348118#discussion_r1835367673
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  libsoup,
> +  nodejs,
> +  npmHooks,
> +  openssl,
> +  pkg-config,
> +  rustPlatform,
> +  stdenv,
> +  webkitgtk,

Needs to be a specific version
