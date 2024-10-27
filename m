From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 27 Oct 2024 15:20:27 +0000
Message-ID: <308097.c2440064430@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2440064430
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can y'all confirm if ALVR is still working for you on latest NixOS unstable? I'm having [this problem](https://github.com/alvr-org/ALVR/issues/2476), and returning to an older nixos generation (which had the same nvidia drivers, so that's not at blame) fixes it.

There may be some issues on the latest unstable versions. I've been writing in the Gaming channel on Matrix with @K900 , but I'm running out of patience trying to get this all to work atm.

My main problem is, that SteamVR CONSTANTLY wants to block the addon from running. I can't manage the addons for SteamVR, since it seems to be some Electron BS that SOMETIMES works, but most likely it does not. The SteamVR settings sometimes works on Plasma, but rarely if ever on i3, for some reason. I'm not sure if it's because of the latest unstable, or whatever. But I've been working on this basic basic problem for 5 hours by now, and my patience is running thin. Not being able to enable the damn addon again is frustrating to say the least.
