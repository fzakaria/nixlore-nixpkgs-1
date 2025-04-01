From: "WillsterJohnson" <WillsterJohnson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: browser dock option missing
Date: Tue, 01 Apr 2025 05:56:09 +0000
Message-ID: <393285.c2768175386@nixpkgs.nixlore.dev>
In-Reply-To: <393285@nixpkgs.nixlore.dev>
References: <393285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393285#issuecomment-2768175386
X-GitHub-Login: WillsterJohnson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely an issue in Nix. I updated my flake recently, and now the option to add a browser source has vanished - this was available and working perfectly until then.

Any idea how I can revert to the previous version I was on?

Edit;

> docks will work fine if you run OBS in X11

I switched to X11 via `services.xserver.displayManager.gdm.wayland = false;` as advised in https://discourse.nixos.org/t/configuring-x11-for-gnome/19113.
I *still* don't have the browser source option nor the browser dock option.
So no, it appears they wont work in X11 either, there's got to be more to it than that.
