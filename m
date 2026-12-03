From: "SPFabGerman" <SPFabGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: The game no longer launches
Date: Thu, 03 Dec 2026 19:08:15 +0000
Message-ID: <370680.c7389207257@nixpkgs.nixlore.dev>
In-Reply-To: <370680@nixpkgs.nixlore.dev>
References: <370680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370680#issuecomment-7389207257
X-GitHub-Login: SPFabGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I know this is somewhat stale, but in case someone else wants to play the game and also comes across this issue, I wanted to say that I made a flake for AM2R [here](https://github.com/SPFabGerman/AM2R-on-Nix). I use an FHS environment and setup the linker library path to use the libraries that are already provided by the Autopatcher, as this gave me a more stable experience than linking against the Nixpkgs libraries. (I had some issues with great lag in some areas. No idea why, though.) The flake builds the game directly and does not rely on AM2RLauncher, so there is currently no mod support. But it shouldn't be too hard to add, if someone wants it.
