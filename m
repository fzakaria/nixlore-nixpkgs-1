From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910.haskell-language-server: fix package
Date: Tue, 27 Aug 2024 14:26:37 +0000
Message-ID: <337720.c2312726359@nixpkgs.nixlore.dev>
In-Reply-To: <337720@nixpkgs.nixlore.dev>
References: <337720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337720#issuecomment-2312726359
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, wait one more thing we should enable the hls job for 9.10 now. Can you drop the right line from release-haskell.nix (search for haskell-language-server)?
