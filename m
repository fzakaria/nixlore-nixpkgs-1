From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.mediathekview: init at 1.0.9
Date: Wed, 28 Feb 2024 18:21:10 +0000
Message-ID: <289562.rc1506391789@nixpkgs.nixlore.dev>
In-Reply-To: <289562.rc1501470741@nixpkgs.nixlore.dev>
References: <289562@nixpkgs.nixlore.dev> <289562.rc1501470741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289562#discussion_r1506391789
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/mediathekview/default.nix b/pkgs/applications/video/kodi/addons/mediathekview/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-XYyocXFTiYO7Ar0TtxjpCAy2Ywtnwb8BTxdKxwDWm4Y=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    myconnpy
> +  ];
> +
> +  passthru.updateScript = addonUpdateScript {

that sounds like a mistake yeah

if a package was originally using the kodi repo for source and then switched to github i can see how that would get missed pretty easily
