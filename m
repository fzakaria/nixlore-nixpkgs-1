From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup register refuses to install a library that includes a plugin in its cabal files' ghc-options
Date: Wed, 11 Sep 2024 18:16:43 +0000
Message-ID: <341196.c2344368603@nixpkgs.nixlore.dev>
In-Reply-To: <341196@nixpkgs.nixlore.dev>
References: <341196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341196#issuecomment-2344368603
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like #302464. In that case that'd be a Cabal bug that's fixed in whatever GHC 9.10 ships.
