From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apriltag: init at v3.4.3
Date: Sun, 23 Mar 2025 11:33:37 +0000
Message-ID: <392308.rc2009086290@nixpkgs.nixlore.dev>
In-Reply-To: <392308.rc2009073452@nixpkgs.nixlore.dev>
References: <392308@nixpkgs.nixlore.dev> <392308.rc2009073452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392308#discussion_r2009086290
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apriltag/package.nix b/pkgs/by-name/ap/apriltag/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +let
> +  opencv4WithGtk = opencv4.override {
> +    enableGtk2 = true; # For GTK2 support
> +    enableGtk3 = true; # For GTK3 support
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "AprilTags";

Thanks for the notes! Will apply the suggestions.
