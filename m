From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 09 Dec 2024 20:26:13 +0000
Message-ID: <327311.c2529372499@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2529372499
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up enabling writing my own minifakeroot that also works with macOS: https://git.clan.lol/clan/clan-core/src/commit/05bae0f85c025cabb57577777b26d77a45983467/pkgs/minifakeroot/default.nix
