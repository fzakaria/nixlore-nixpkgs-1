From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mmark-ext: unbreak on ghc9.8
Date: Sat, 23 Mar 2024 11:18:50 +0000
Message-ID: <298331.r1956364133@nixpkgs.nixlore.dev>
In-Reply-To: <298331@nixpkgs.nixlore.dev>
References: <298331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298331#pullrequestreview-1956364133
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just apply `    ghc-syntax-highlighter = self.ghc-syntax-highlighter_0_0_11_0;` as a global override to the 9.8 configuration since the version we inherit from 9.6 will never build with the `ghc-lib-parser` override we already have
