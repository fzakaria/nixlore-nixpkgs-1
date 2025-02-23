From: "zedseven" <zedseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Sun, 23 Feb 2025 15:00:51 +0000
Message-ID: <303669.c2676910753@nixpkgs.nixlore.dev>
In-Reply-To: <303669@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#issuecomment-2676910753
X-GitHub-Login: zedseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday, I used your changes from `26aeb02` and updated Plover to 4.0.0 in my configuration.

There were two issues I had to fix, so I thought I'd share my changes here so they can be integrated (if necessary):
1. The GUI wasn't working - this seemed to be caused by a generic Python `pkg_resources.UnknownExtra` issue that caused `gui_qt` to not be loaded: https://github.com/zedseven/nixos-configuration/commit/ab8dc2cdf6221015ed77625180941d86fc4a1ea2
2. It kept complaining that it couldn't find `libdbus-1` - I don't know if this was causing any actual problems though: https://github.com/zedseven/nixos-configuration/commit/fafa39804e9de8b8fe6618038470993d12047fae
