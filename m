From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] haskellPackages: update stackage and hackage
Date: Sun, 15 Dec 2024 18:18:40 +0000
Message-ID: <354270.c2543988474@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270#issuecomment-2543988474
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, about a Hydra jobset. I haven't noticed any plans around platforms, but I assume it's best to do the first eval just with x86_64-linux? (and add something later?)

Sounds good! *-darwin is sometimes quite problematic, aarch64-linux is unproblematic, but I think builds take longer in general (although this may have changed).
