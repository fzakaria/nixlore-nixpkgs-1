From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Mon, 12 Aug 2024 18:57:19 +0000
Message-ID: <333086.r2233804209@nixpkgs.nixlore.dev>
In-Reply-To: <333086@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#pullrequestreview-2233804209
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just for reference, seems like the [`senf`](https://pypi.org/project/senf) Python package isn't referenced anymore in the Nix derivation for Quod Libet, compared to your earlier commits. Seems like the source code of Quod Libet has a [copy](https://github.com/quodlibet/quodlibet/tree/3dcf31dfc8db9806d1f73a47fdabc950d35ded1d/quodlibet/packages/senf) of the [source code](https://github.com/quodlibet/senf/tree/b7400b90e576bac79a7d069a6e2f3b40b9ad19b3/senf) of that Python package, so it works just fine.

That's fine to merge, just might be a bit confusing for a random person stumbling upon it later.

Reviewed-by: paveloom <paveloom@users.noreply.github.com>
