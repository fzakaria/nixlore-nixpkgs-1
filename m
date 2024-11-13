From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Wed, 13 Nov 2024 01:12:26 +0000
Message-ID: <355557.rc1839144695@nixpkgs.nixlore.dev>
In-Reply-To: <355557.rc1839112683@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev> <355557.rc1839112683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#discussion_r1839144695
X-GitHub-Login: sarahec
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

That one's an accidental inclusion. (Just getting used to jujutsu). It'll be gone in a few minutes.
