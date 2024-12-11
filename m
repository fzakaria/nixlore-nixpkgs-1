From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Wed, 11 Dec 2024 21:41:17 +0000
Message-ID: <335647.c2537251013@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#issuecomment-2537251013
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can confirm my script completely ignores the line in #363768.

We should have run `nix-build . -A nixosTests.redis` to prevent this. Are there any other commands that are more "leightweight" to detect this? i tried `nix-instantiate --parse` but no success.
