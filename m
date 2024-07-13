From: "ewann" <ewann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter local development issues
Date: Sat, 13 Jul 2024 04:04:32 +0000
Message-ID: <271042.c2226761800@nixpkgs.nixlore.dev>
In-Reply-To: <271042@nixpkgs.nixlore.dev>
References: <271042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271042#issuecomment-2226761800
X-GitHub-Login: ewann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.nixos.org/t/pkgs-gtk3-cannot-find-xlib-h-even-with-the-package-present/21574/3

specifically:
buildInputs = with pkgs; [
    at-spi2-core.dev
    clang
    cmake
    dart
    dbus.dev
    flutter
    gtk3
    libdatrie
    libepoxy.dev
    libselinux
    libsepol
    libthai
    libxkbcommon
    ninja
    pcre
    pkg-config
    util-linux.dev
    xorg.libXdmcp
    xorg.libXtst
  ];

at the time of writing appears to help get past https://github.com/NixOS/nixpkgs/issues/271042#issuecomment-1837232645 @Nexushunter fyi
