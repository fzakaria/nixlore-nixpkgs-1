From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Sun, 10 Aug 2025 14:15:14 +0000
Message-ID: <422342.c3172664477@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3172664477
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't get picked up, I'm just patching nixpkgs instead. ~~I had to exclude the file `utils/ghc-toolchain/src/GHC/Toolchain/Tools/Link.hs` from the patch because it wasn't found.~~ Building now.
