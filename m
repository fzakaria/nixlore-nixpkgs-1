From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonup-qt does not start
Date: Sat, 08 Jun 2024 15:09:06 +0000
Message-ID: <316005.c2156070441@nixpkgs.nixlore.dev>
In-Reply-To: <316005@nixpkgs.nixlore.dev>
References: <316005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316005#issuecomment-2156070441
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding wayland to QT_QPA_PLATFORM gave me the same result.

In regards to the `Could not find the Qt platform plugin "xcb" in ""`, the [NixOS wiki on Qt](https://nixos.wiki/wiki/Qt) says, "The package will need to be fixed to use [the new [https://github.com/NixOS/nixpkgs/issues/65399](https://github.com/NixOS/nixpkgs/issues/65399) `wrapQtAppsHook`]. The hook wraps every qt application with adding `QT_PLUGIN_PATH` and `XDG_DATA_DIRS` as well as `XDG_CONFIG_DIRS`.See [wrap-qt-apps-hook.sh in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-19.09/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh)
