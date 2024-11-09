From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc983.haskell-language-server: unbreak
Date: Sat, 09 Nov 2024 15:05:18 +0000
Message-ID: <354305.c2466250870@nixpkgs.nixlore.dev>
In-Reply-To: <354305@nixpkgs.nixlore.dev>
References: <354305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354305#issuecomment-2466250870
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears your change was largely untested. The patch was applied to the wrong package (HLS instead of ghcide) and wouldn't apply due to an extra prefix from the monorepo it lives in. I've made the necessary change in d76940773adeff338d47b2d7c79a23da0d96e282.
