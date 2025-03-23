From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: add mount to bin path
Date: Sun, 23 Mar 2025 09:54:36 +0000
Message-ID: <392180.rc2009064541@nixpkgs.nixlore.dev>
In-Reply-To: <392180.patch.6a4c86d2b371@nixpkgs.nixlore.dev>
References: <392180@nixpkgs.nixlore.dev> <392180.patch.6a4c86d2b371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392180#discussion_r2009064541
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debootstrap/package.nix b/pkgs/by-name/de/debootstrap/package.nix
> @@ -37,6 +37,7 @@ let
>      gnused
>      gnutar
>      gzip
> +    mount

You also need to add mount to the parameter list at the start of the file :)
