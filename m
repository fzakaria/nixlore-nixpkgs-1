From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Wed, 13 Nov 2024 01:00:16 +0000
Message-ID: <355557.rc1839112683@nixpkgs.nixlore.dev>
In-Reply-To: <355557.r2431281440@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev> <355557.r2431281440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#discussion_r1839112683
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
> @@ -38,21 +36,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  buildInputs = [
> +    atk
> +    cairo
> +    gdk-pixbuf
> +    glib
> +    gtk3
> +    pango
> +  ];

Package needs its own commit.
