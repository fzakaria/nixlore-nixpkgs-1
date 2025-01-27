From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deskthing: init at 0.10.3
Date: Mon, 27 Jan 2025 11:21:11 +0000
Message-ID: <372690.rc1930367932@nixpkgs.nixlore.dev>
In-Reply-To: <372690.patch.262f30e9386b@nixpkgs.nixlore.dev>
References: <372690@nixpkgs.nixlore.dev> <372690.patch.262f30e9386b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372690#discussion_r1930367932
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskthing/package.nix b/pkgs/by-name/de/deskthing/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "deskthing";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ItsRiprod/DeskThing/releases/download/v${version}-beta/deskthing-linux-${version}-setup.AppImage";
> +    hash = "sha256-6MX1SeeZu3aLuqHaR94UMGfJ5IcgVSMseCay45no2Ts=";
> +  };
> +
> +  appimageContents = appimageTools.extractType1 { inherit pname src; };

What is this for? It appears to be unused
