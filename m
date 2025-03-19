From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9122: init at 9.12.2
Date: Wed, 19 Mar 2025 23:16:22 +0000
Message-ID: <390207.r2700522788@nixpkgs.nixlore.dev>
In-Reply-To: <390207@nixpkgs.nixlore.dev>
References: <390207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390207#pullrequestreview-2700522788
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not add an ad hoc refactor of haskell-packages.nix in this change and just copy & paste as it used to be done. We can discuss possible improvements on #378063.
