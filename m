From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.101.0 -> 0.102.0
Date: Wed, 05 Feb 2025 21:12:20 +0000
Message-ID: <379627.c2638032313@nixpkgs.nixlore.dev>
In-Reply-To: <379627@nixpkgs.nixlore.dev>
References: <379627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379627#issuecomment-2638032313
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither combination of `export TERM=dumb` and `export COLUMNS=100` inside the `checkPhase` works.

I created a dummy derivation that prints the size of the terminal during the build and the result is 80 columns and 24 lines (the lines that break are 87 chars long)

Unless anyone with knowledge on how to fix this on our side chimes in I'd suggest skipping those tests for now and moving on with the update ✨
