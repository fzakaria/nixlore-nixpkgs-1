From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc902Binary: init at 9.0.2
Date: Tue, 27 May 2025 20:56:45 +0000
Message-ID: <411397.c2914022874@nixpkgs.nixlore.dev>
In-Reply-To: <411397@nixpkgs.nixlore.dev>
References: <411397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411397#issuecomment-2914022874
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully built `elm-format` which uses GHC 9.4 with this PR and #410085 applied on top which builds fine (on x86_64-linux). I've tested compilation with the 9.0.2 bindist on all platforms except aarch64-linux (which I can't access right now), but I've verified the hash is correct there.
