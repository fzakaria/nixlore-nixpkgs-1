From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Tue, 01 Jul 2025 12:40:56 +0000
Message-ID: <421352.c3023852854@nixpkgs.nixlore.dev>
In-Reply-To: <421352@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#issuecomment-3023852854
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a new version with the changed name.

@ryand56 switched to finalAttrs, thanks!

@acid-bong squashed the commits, thanks!

I am a bit unsure about description notation. Is md-like notation for the packages alright? To really specify runtime dependencies I would need to create a separate nix module, right?
