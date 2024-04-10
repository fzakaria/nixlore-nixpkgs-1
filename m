From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] GNOME: update extensions for v46
Date: Wed, 10 Apr 2024 11:19:42 +0000
Message-ID: <302860.rc1559267598@nixpkgs.nixlore.dev>
In-Reply-To: <302860.rc1559264256@nixpkgs.nixlore.dev>
References: <302860@nixpkgs.nixlore.dev> <302860.rc1559264256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302860#discussion_r1559267598
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/impatience/default.nix b/pkgs/desktops/gnome/extensions/impatience/default.nix
> @@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    # Add gnome-shell 46 support
> +    (fetchpatch {
> +      url = "https://github.com/timbertson/gnome-shell-impatience/commit/5a14a58e6eb1d95e22fc6795c60c9760d011aa06.patch";
> +      hash = "sha256-lyMQjTWJqr+JCQvKeMBC+IV5FH4aLSK61LBYQTo5xuU=";
> +    })
> +  ];
> +

Thank you! I've dropped the commit adding the patch and bumped to 0.5.1.
