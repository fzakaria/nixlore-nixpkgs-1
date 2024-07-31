From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeline: init at 1.15.0
Date: Wed, 31 Jul 2024 13:02:51 +0000
Message-ID: <331039.rc1698473163@nixpkgs.nixlore.dev>
In-Reply-To: <331039.rc1698410761@nixpkgs.nixlore.dev>
References: <331039@nixpkgs.nixlore.dev> <331039.rc1698410761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331039#discussion_r1698473163
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    glib
> +    pkg-config
> +    desktop-file-utils
> +    appstream
> +    ninja
> +    rustc
> +    cargo
> +    openssl

upstream has a flake where it defines the build process.
