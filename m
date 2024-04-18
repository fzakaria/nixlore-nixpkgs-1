From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc{9{6,8},HEAD}: use patched ghcSrc across all involved derivations
Date: Thu, 18 Apr 2024 22:27:15 +0000
Message-ID: <304652.r2010026808@nixpkgs.nixlore.dev>
In-Reply-To: <304652@nixpkgs.nixlore.dev>
References: <304652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304652#pullrequestreview-2010026808
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It does not feel very pretty, because we kinda side-step the normal patch mechanism.
But I guess it is more robust and flexible.

Besides that I trust your judgement on this.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
