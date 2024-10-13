From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satisfactorymodmanager: init at 3.0.3
Date: Sun, 13 Oct 2024 23:12:08 +0000
Message-ID: <348137.rc1798616891@nixpkgs.nixlore.dev>
In-Reply-To: <348137.patch.aea3e21b65f5@nixpkgs.nixlore.dev>
References: <348137@nixpkgs.nixlore.dev> <348137.patch.aea3e21b65f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348137#discussion_r1798616891
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +let
> +  # is this reproducible?
> +  fonts-declarations = fetchurl {
> +    name = "satisfactorymodmanager-font-declarations.css";
> +    url = "https://fonts.googleapis.com/css2?family=Atkinson+Hyperlegible&family=Roboto&family=Roboto+Mono&family=Material+Icons&family=Noto+Color+Emoji&display=swap";
> +    hash = "sha256-h0y8wHmpYbJsd3ywqHuLyGM8oeqY59QwOUcFgGnMZ+Q=";
> +  };

The licenses of this should be added. The `Robot-Mono` font is `ASL2` licensed for example.
