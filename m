From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mopidy-argos: init at version 1.15.0
Date: Fri, 29 Nov 2024 08:06:27 +0000
Message-ID: <273471.rc1863107290@nixpkgs.nixlore.dev>
In-Reply-To: <273471.patch.84500a07429c@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev> <273471.patch.84500a07429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471#discussion_r1863107290
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/argos.nix b/pkgs/applications/audio/mopidy/argos.nix
> @@ -0,0 +1,67 @@
> [...]
> +  desktop-file-utils,
> +  python3,
> +  wrapGAppsHook3,
> +  gobject-introspection,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "mopidy-argos";
> +  version = "1.14.0";

```suggestion
python3Packages.buildPythonApplication rec {
  pname = "mopidy-argos";
  version = "1.14.0";
  pyproject = false; # Built with meson
```
