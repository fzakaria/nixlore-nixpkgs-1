From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.clarabel: 0.8.1 -> 0.9.0
Date: Fri, 07 Jun 2024 06:42:37 +0000
Message-ID: <317903.r2103756788@nixpkgs.nixlore.dev>
In-Reply-To: <317903@nixpkgs.nixlore.dev>
References: <317903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317903#pullrequestreview-2103756788
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 317903` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist

  24 packages built:

- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.clarabel
- python311Packages.clarabel.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.qpsolvers
- python311Packages.qpsolvers.dist
- python311Packages.qutip
- python311Packages.qutip.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.clarabel
- python312Packages.clarabel.dist
- python312Packages.cvxpy
- python312Packages.cvxpy.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.qpsolvers
- python312Packages.qpsolvers.dist
- python312Packages.qutip
- python312Packages.qutip.dist

bambi is already failing on master: https://hydra.nixos.org/build/260977850

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
