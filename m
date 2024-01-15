From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-cli: install man pages
Date: Mon, 15 Jan 2024 09:11:56 +0000
Message-ID: <280814.c1891636702@nixpkgs.nixlore.dev>
In-Reply-To: <280814@nixpkgs.nixlore.dev>
References: <280814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280814#issuecomment-1891636702
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change has already been made on haskell-updates. 

Ah, thanks. I'll close this, then.

> On master, the haskellPackages.pandoc package has the man pages.

The thing is that `pkgs.pandoc` doesn't have the manual, `haskellPackages.pandoc` does, but doesn't contain the `pandoc` executable and probably pulls in GHC and a ton of dependencies.
