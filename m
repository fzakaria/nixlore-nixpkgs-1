From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.1 -> 2.0.3
Date: Sun, 03 Mar 2024 16:05:07 +0000
Message-ID: <291469.r1913034560@nixpkgs.nixlore.dev>
In-Reply-To: <291469@nixpkgs.nixlore.dev>
References: <291469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291469#pullrequestreview-1913034560
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 291469` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- haskellPackages.xgboost-haskell
- haskellPackages.xgboost-haskell.doc
- python311Packages.xgboost
- python311Packages.xgboost.dist
- xgboost
- xgboostWithCuda

LGTM, but could you set `meta.mainProgram`?

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
