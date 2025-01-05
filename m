From: "ftsimas" <ftsimas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itgmania: init at 0.9.0
Date: Sun, 05 Jan 2025 18:20:15 +0000
Message-ID: <355725.c2571710343@nixpkgs.nixlore.dev>
In-Reply-To: <355725@nixpkgs.nixlore.dev>
References: <355725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355725#issuecomment-2571710343
X-GitHub-Login: ftsimas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> works well for me, if i `cd ./result/bin` before running it, otherwise it exits w/o saying why. have you seen that before? it can be fixed by wrapping `itgmania` like so:

Thanks for testing it out! I had no problems running it from the terminal or launching it through a frontend (i.e. [emulationstation-de](https://search.nixos.org/packages?channel=unstable&show=emulationstation-de)). I couldn't however get it to launch through Plasma's application launcher, which showcased the same symptoms you are describing.

Your suggested fix seems to remedy the issue above and is certainly getting included. Thank you for your contribution!
