From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pakcs: 3.6.0 -> 3.7.2, build on ghc9
Date: Fri, 04 Oct 2024 12:28:13 +0000
Message-ID: <346268.c2393595767@nixpkgs.nixlore.dev>
In-Reply-To: <346268@nixpkgs.nixlore.dev>
References: <346268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346268#issuecomment-2393595767
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seriously recommend that we activate the pakcs job in pkgs/top-level/release-haskell.nix (uncomment line 335) so that we notice when one of the haskell-updates breaks pakcs again.
