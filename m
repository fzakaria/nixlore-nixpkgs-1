From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] haskellPackages: update stackage and hackage
Date: Sat, 31 Aug 2024 13:35:45 +0000
Message-ID: <335932.c2322899399@nixpkgs.nixlore.dev>
In-Reply-To: <335932@nixpkgs.nixlore.dev>
References: <335932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335932#issuecomment-2322899399
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hydra-report.hs` requires `NIX_PATH=nixpkgs=.` at the moment due to #338097 until the channel has advanced.
