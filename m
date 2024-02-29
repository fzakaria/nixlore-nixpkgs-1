From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Thu, 29 Feb 2024 14:28:44 +0000
Message-ID: <289642.rc1507677440@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1507677440
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    qt5.qtwebengine
> +    qt5.qtquickcontrols2
> +    lomiri.lomiri-ui-toolkit
> +    lomiri.lomiri-ui-extras
> +    lomiri.lomiri-api
> +    lomiri.lomiri-indicator-network # Lomiri.Connectivity module
> +    lomiri.qqc2-suru-style
> +    lomiri.suru-icon-theme

I think icons are one of the few things we want to be impurely-supplied to the environment, so different icon themes can be used without rebuilding everything.
