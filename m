From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: propagate wayland
Date: Mon, 02 Dec 2024 19:46:51 +0000
Message-ID: <359559.rc1866516688@nixpkgs.nixlore.dev>
In-Reply-To: <359559.rc1866513487@nixpkgs.nixlore.dev>
References: <359559@nixpkgs.nixlore.dev> <359559.rc1866513487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359559#discussion_r1866516688
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
> @@ -13,9 +13,9 @@ qtModule {
>    # wayland-scanner needs to be propagated as both build
>    # (for the wayland-scanner binary) and host (for the
>    # actual wayland.xml protocol definition)
> -  propagatedBuildInputs = [ qtbase qtdeclarative wayland-scanner ];
> -  propagatedNativeBuildInputs = [ wayland wayland-scanner ];

Are you sure? There are no binaries in `wayland`.
