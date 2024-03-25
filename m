From: "ri-char" <ri-char@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] affine: init at 0.13.1
Date: Mon, 25 Mar 2024 01:06:23 +0000
Message-ID: <294925.rc1536960452@nixpkgs.nixlore.dev>
In-Reply-To: <294925.rc1536832241@nixpkgs.nixlore.dev>
References: <294925@nixpkgs.nixlore.dev> <294925.rc1536832241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294925#discussion_r1536960452
X-GitHub-Login: ri-char
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +, fetchurl
> +, stdenvNoCC
> +, copyDesktopItems
> +, makeDesktopItem
> +, unzip
> +, bash
> +, electron
> +, commandLineArgs ? ""

Electron applications usually need this. It allows user to pass extra arguments to electron. For example, `--enable-wayland-ime` is needed if someone wants to use input method in wayland.
