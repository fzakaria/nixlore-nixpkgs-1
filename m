From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: pass --enable-wayland-ime to electron under wayland session with NIXOS_OZONE_WL=1
Date: Mon, 03 Jun 2024 21:53:40 +0000
Message-ID: <316993.c2146190385@nixpkgs.nixlore.dev>
In-Reply-To: <316993@nixpkgs.nixlore.dev>
References: <316993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316993#issuecomment-2146190385
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fine with adding the wayland-ime flag as long as it's gated behind some arg or envvar. Most likely `NIXOS_OZONE_WL` itself, same as the existing flags.
> That being said I don't really have a setup to test it, as I only use sway

I can update my PR after testing this. That should work for tablet and virtual keyboard use (tested on sway, hyprland, and plasma), and should also work for fctx users as well, per their wiki.
