From: "slam-bert" <slam-bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: init at 0.5.4
Date: Sun, 14 Jan 2024 21:29:29 +0000
Message-ID: <279958.c1891077590@nixpkgs.nixlore.dev>
In-Reply-To: <279958@nixpkgs.nixlore.dev>
References: <279958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279958#issuecomment-1891077590
X-GitHub-Login: slam-bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp `ofborg` has `rmg.passthru.tests on aarch64-darwin` and `rmg on aarch64-darwin`running for some reason, even though I marked the `platforms` in `meta` as `platforms.linux`. When I visited the `ofborg` web interface, I found that the two checks seem to be stuck on `Subscribing to "nixos/nixpkgs.279958"...`. Is there a way to fix this?
