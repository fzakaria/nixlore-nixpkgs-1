From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix `regenerate-hackage-packages`
Date: Mon, 30 Jun 2025 09:36:02 +0000
Message-ID: <421127.c3018467121@nixpkgs.nixlore.dev>
In-Reply-To: <421127@nixpkgs.nixlore.dev>
References: <421127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421127#issuecomment-3018467121
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterbecich The issue you were seeing must have been due to another issue. Nothing in the commit range of the update of `cabal2nix-unstable` fixes such a failure. In fact, cabal2nix doesn't implement parsing cabal files, so all other things being equal, updating it would never make a difference.
