From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: fix clipboard issue
Date: Sun, 28 Jan 2024 09:49:14 +0000
Message-ID: <284202.c1913536785@nixpkgs.nixlore.dev>
In-Reply-To: <284202@nixpkgs.nixlore.dev>
References: <284202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284202#issuecomment-1913536785
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that you mention other distributions means that you don’t understand why NixOS is better than them.

By this logic, I can omit the `ddcutil` in the [ddcci-plasmoid](https://github.com/NixOS/nixpkgs/blob/31ad6501d7c15b3d4aabff6ac87b6c35d18875da/pkgs/development/python-modules/ddcci-plasmoid-backend/default.nix#L32) dependencies and say, install `ddcutil` yourself. And the widget will crash with a message "**ddcutil: No such file or directory**". What's the point of this extension if it doesn't work?

Nix allows you to install packages in one line, without doing almost anything else. And you're suggesting we stop wrapping runtime dependencies because other distributions do the same? Then the `configuration.nix` will turn into something like [steam-run](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/games/steam/fhsenv.nix).

If a program does not work properly, then people usually uninstall it and install another one so as not to waste precious time trying to figure out why. I spent this time and I want other people not to waste it and just use `micro`.

In fact, you are proposing to remove the `wl-clipboard` from about 30 packages in `nixpkgs`. For example
[here](https://github.com/NixOS/nixpkgs/blob/fd5ee6d9f52d234fb5eb2708e8652e4f460836c4/pkgs/tools/misc/license-cli/default.nix#L46) and [here](https://github.com/NixOS/nixpkgs/blob/fd5ee6d9f52d234fb5eb2708e8652e4f460836c4/pkgs/applications/networking/discordo/default.nix#L26).
