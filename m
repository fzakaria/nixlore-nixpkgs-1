From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 19:52:15 +0000
Message-ID: <392060.c2746389476@nixpkgs.nixlore.dev>
In-Reply-To: <392060@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#issuecomment-2746389476
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to report that it works, however I had to update music-assistant to 2.5.0b15 to get working playback. That happens with the upstream Docker deployment as well and is most likely related to some quirks of the IKEA Symfonisk players. But even with 2.4.4 I could see the player, its state and change volume.
