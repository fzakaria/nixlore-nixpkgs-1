From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 07 Aug 2024 04:16:33 +0000
Message-ID: <323927.c2272584923@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#issuecomment-2272584923
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took the opportunity to update to `0.48.0`. Had to add `aiohappyeyeballs` as a dependency even though it's supposed to be transitive. It's a direct dependency of `aiohttp`, but I couldn't find it as part of the [package definition](https://github.com/NixOS/nixpkgs/blob/883180e6550c1723395a3a342f830bfc5c371f6b/pkgs/development/python-modules/aiohttp/default.nix#L137).
