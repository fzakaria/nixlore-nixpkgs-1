From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mangohud: missing libX11.so
Date: Thu, 29 May 2025 04:57:06 +0000
Message-ID: <411956.c2918295435@nixpkgs.nixlore.dev>
In-Reply-To: <411956@nixpkgs.nixlore.dev>
References: <411956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411956#issuecomment-2918295435
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, displaying by default was disabled in my config. Testing with [the example config](https://github.com/flightlessmango/MangoHud/blob/master/data/MangoHud.conf) suggests that only keybinds are broken.

I wonder if hardcoding libX11.so in the LD_LIBRARY_PATH would cause issues. My hope is that the game would use the correct version if it's picky, and then it would just be available as a fallback if necessary, but I don't know enough about dynamic linking.
