From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-datasize: unbreak
Date: Sun, 19 Jan 2025 18:27:34 +0000
Message-ID: <375121.c2600971444@nixpkgs.nixlore.dev>
In-Reply-To: <375121@nixpkgs.nixlore.dev>
References: <375121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375121#issuecomment-2600971444
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do I need to do now? Mark that as broken explicitly?

Yes, pretty much. The script was mostly designed with haskell-updates in mind where this would happen semi-automatically at the end of the iteration.
