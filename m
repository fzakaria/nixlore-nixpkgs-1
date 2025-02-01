From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-fonts: init at v48.2
Date: Sat, 01 Feb 2025 21:26:37 +0000
Message-ID: <378641.rc1938348582@nixpkgs.nixlore.dev>
In-Reply-To: <378641.rc1938348153@nixpkgs.nixlore.dev>
References: <378641@nixpkgs.nixlore.dev> <378641.rc1938348153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378641#discussion_r1938348582
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/adwaita-fonts/default.nix b/pkgs/data/fonts/adwaita-fonts/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "adwaita-fonts";
> +  version = "48.2";
> +
> +  src = fetchzip {
> +    url = "https://gitlab.gnome.org/GNOME/adwaita-fonts/-/archive/${version}/adwaita-fonts-${version}.tar.gz";
> +    sha256 = "sha256-rXr4U5k0MUz766F5kVssZfM6Ra/hQOe/HLpGss2aZuo=";
> +  };

ok
