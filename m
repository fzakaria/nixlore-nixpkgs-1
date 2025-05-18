From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Sun, 18 May 2025 09:26:45 +0000
Message-ID: <367686.c2888882435@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-2888882435
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is not enough which my message was about. If you look at the actual package expression you'll see that this override would not affect all uses of stdenv.
