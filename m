From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Sat, 17 May 2025 21:18:28 +0000
Message-ID: <407465.c2888588014@nixpkgs.nixlore.dev>
In-Reply-To: <407465@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#issuecomment-2888588014
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so eval is at least not failing now. But, I'm not sure whether it works, yet.

I would have expected #407920 to have a label added now, but it was not. Will investigate.

Edit: Ah no, that's one of the cases where I edit the postgresql file, but actually don't cause a postgresql rebuild - only other packages do. So I'm not counted as a maintainer.
