From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot is broken on wlroots-based compositors because USE_WAYLAND_GRIM is not set.
Date: Sat, 23 Mar 2024 01:57:23 +0000
Message-ID: <292700.c2016303542@nixpkgs.nixlore.dev>
In-Reply-To: <292700@nixpkgs.nixlore.dev>
References: <292700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292700#issuecomment-2016303542
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the overlay above works for me.

There's a small caveat: `grim` should be available in the PATH, otherwise the setup will be a little more janky.
