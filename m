From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ecos: drop redundant `disable-warnings-if-gcc13`
Date: Wed, 06 Mar 2024 07:48:38 +0000
Message-ID: <293601.r1918981528@nixpkgs.nixlore.dev>
In-Reply-To: <293601@nixpkgs.nixlore.dev>
References: <293601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293601#pullrequestreview-1918981528
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 293601` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.scikit-survival
- python311Packages.scikit-survival.dist

  14 packages built:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.ecos
- python311Packages.ecos.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.qpsolvers
- python311Packages.qpsolvers.dist
- python311Packages.qutip
- python311Packages.qutip.dist

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
