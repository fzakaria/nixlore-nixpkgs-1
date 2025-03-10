From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Mon, 10 Mar 2025 14:37:31 +0000
Message-ID: <388238.c2710822497@nixpkgs.nixlore.dev>
In-Reply-To: <388238@nixpkgs.nixlore.dev>
References: <388238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388238#issuecomment-2710822497
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ignoring doc/test targets temporarily to overcome kitty build error:

I found that even with that stanza in place, _darwin-rebuild build --flake_ still fails for me in the same way.
