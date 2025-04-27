From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 5.18.2 -> 5.19.0
Date: Sun, 27 Apr 2025 23:20:48 +0000
Message-ID: <401305.c2833689749@nixpkgs.nixlore.dev>
In-Reply-To: <401305@nixpkgs.nixlore.dev>
References: <401305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401305#issuecomment-2833689749
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NIXOS_OZONE_WL is the same as it was before this pr, so we should be good

Oh, that means it's broken then. I have "Wayland Support" enabled in the settings too, and it's still using XWayland.

When I build the package and look at `/bin/tidal-hifi`, it is a binary, not a wrapper.
