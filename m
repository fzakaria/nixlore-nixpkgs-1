From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc984: self-bootstrap on aarch64 musl
Date: Thu, 10 Apr 2025 11:15:34 +0000
Message-ID: <395724.r2756289543@nixpkgs.nixlore.dev>
In-Reply-To: <395724@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724#pullrequestreview-2756289543
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should merge this into staging directly as to not interfere with the stabilization of the new haskell-updates rotation. the addition of the new bindist could be picked onto master directly, but not sure whether it's worth it. Overall it looks good to me, I'm running some sanity check builds now (though not on aarch64-linux since I don't have a machine available at the moment, but I trust you tested that…).
