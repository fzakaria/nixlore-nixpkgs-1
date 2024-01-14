From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-cli: install man pages
Date: Sun, 14 Jan 2024 15:15:08 +0000
Message-ID: <280814.c1890979814@nixpkgs.nixlore.dev>
In-Reply-To: <280814@nixpkgs.nixlore.dev>
References: <280814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280814#issuecomment-1890979814
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that’s an issue. We never update pandoc in staging. We always do it in haskell-updates, but the hydra job for haskell-updates does not build all those reverse deps.
