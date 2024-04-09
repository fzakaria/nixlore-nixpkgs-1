From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure in Haskell libraries using -fplugin flag
Date: Tue, 09 Apr 2024 20:24:18 +0000
Message-ID: <302464.c2045990675@nixpkgs.nixlore.dev>
In-Reply-To: <302464@nixpkgs.nixlore.dev>
References: <302464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302464#issuecomment-2045990675
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an alternative `Cabal` that doesn't exhibit this issue to `setupHaskellDepends` should solve that issue. We can add that as a permanent workaround to `configuration-ghc-9.6.x.nix for affected packages.
