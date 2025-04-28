From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mopidy-argos: init at version 1.15.0
Date: Mon, 28 Apr 2025 08:27:31 +0000
Message-ID: <273471.rc2063167606@nixpkgs.nixlore.dev>
In-Reply-To: <273471.patch.0fd843ca5632@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev> <273471.patch.0fd843ca5632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471#discussion_r2063167606
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mopidy-argos/package.nix b/pkgs/by-name/mo/mopidy-argos/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  appstream-glib,
> +  desktop-file-utils,
> +  wrapGAppsHook3,
> +  gobject-introspection,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "mopidy-argos";
> +  version = "1.14.0";

new version available
