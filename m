From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruqola: init at 2.5.0
Date: Fri, 16 May 2025 09:19:02 +0000
Message-ID: <405242.rc2092679874@nixpkgs.nixlore.dev>
In-Reply-To: <405242.patch.c2f043aafd2d@nixpkgs.nixlore.dev>
References: <405242@nixpkgs.nixlore.dev> <405242.patch.c2f043aafd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405242#discussion_r2092679874
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruqola/package.nix b/pkgs/by-name/ru/ruqola/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    kdePackages.qtkeychain
> +    kdePackages.qtmultimedia
> +    kdePackages.qtnetworkauth
> +    kdePackages.qtwebsockets
> +    kdePackages.sonnet
> +    kdePackages.syntax-highlighting
> +    kdePackages.wrapQtAppsHook
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
    extra-cmake-modules
    kdePackages.wrapQtAppsHook
  ];

  buildInputs = [
    kdePackages.karchive
    kdePackages.kcodecs
    kdePackages.kcoreaddons
    kdePackages.kcrash
    kdePackages.ki18n
    kdePackages.kiconthemes
    kdePackages.kidletime
    kdePackages.kio
    kdePackages.knotifyconfig
    kdePackages.kstatusnotifieritem
    kdePackages.ktextaddons
    kdePackages.ktextwidgets
    kdePackages.kxmlgui
    kdePackages.plasma-activities
    kdePackages.prison
    kdePackages.purpose
    kdePackages.qtbase
    kdePackages.qtkeychain
    kdePackages.qtmultimedia
    kdePackages.qtnetworkauth
    kdePackages.qtwebsockets
    kdePackages.sonnet
    kdePackages.syntax-highlighting
  ];
```
