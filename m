From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwayland: unbork
Date: Thu, 29 Aug 2024 07:29:20 +0000
Message-ID: <338118.rc1735707869@nixpkgs.nixlore.dev>
In-Reply-To: <338118.rc1735699294@nixpkgs.nixlore.dev>
References: <338118@nixpkgs.nixlore.dev> <338118.rc1735699294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338118#discussion_r1735707869
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
> @@ -2,15 +2,16 @@
> [...]
>  , fetchpatch
>  }:
>  
>  qtModule {
>    pname = "qtwayland";
> -  propagatedBuildInputs = [ qtbase qtdeclarative ];
> -  propagatedNativeBuildInputs = [ wayland ];
> +  propagatedBuildInputs = [ qtbase qtdeclarative wayland-scanner ];

Good idea, done.
