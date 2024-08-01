From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Thu, 01 Aug 2024 09:46:39 +0000
Message-ID: <331173.r2212259467@nixpkgs.nixlore.dev>
In-Reply-To: <331173@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#pullrequestreview-2212259467
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`tree-sitter0_21` must not be propagated as a dependency at all, but it is outside the scope of this PR.
I think we can merge it when the commits are squashed.

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
