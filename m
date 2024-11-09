From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-configtool propagates some packages
Date: Sat, 09 Nov 2024 05:05:30 +0000
Message-ID: <354026.c2466052144@nixpkgs.nixlore.dev>
In-Reply-To: <354026@nixpkgs.nixlore.dev>
References: <354026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354026#issuecomment-2466052144
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/edaa7ce8cf995e86302f0d029361303ab863c7da/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh#L110

https://github.com/NixOS/nixpkgs/blob/edaa7ce8cf995e86302f0d029361303ab863c7da/pkgs/development/libraries/kde-frameworks/extra-cmake-modules/setup-hook.sh#L114

Not sure why there are two `extra-cmake-modules` but both propagate dbus packages.
