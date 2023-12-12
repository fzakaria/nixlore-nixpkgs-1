From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add package simplex-chat
Date: Tue, 12 Dec 2023 13:12:03 +0000
Message-ID: <273238.r1777437605@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238#pullrequestreview-1777437605
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Import-from-derivation is not allowed in nixpkgs, so `callCabal2nix` may not be used.

All `simplex-*` packages should be added to the `haskell.packages.*` sets via `non-hackage-packages.nix` or (even better) be uploaded to Hackage by the authors, so that they are included automatically.

If it is necessary to include arbitrary unstable pinned commits of third party dependencies to build simplex-chat, I'd vote against including it. Also make sure to use a tagged release of simplex-chat itself.
