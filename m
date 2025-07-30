From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: 0.24.2 -> 0.25.2
Date: Wed, 30 Jul 2025 11:40:52 +0000
Message-ID: <425169.c3135918425@nixpkgs.nixlore.dev>
In-Reply-To: <425169@nixpkgs.nixlore.dev>
References: <425169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425169#issuecomment-3135918425
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @liljamo.

Perhaps the usage of the `MakeFlags` or the `makeFlagsArray` env var may be a more nixy way of passing the C compiler flag.

Regarding both this PR and [hare's](https://github.com/NixOS/nixpkgs/pull/425176), I'd recommend doing as it was done on [#325334](https://github.com/NixOS/nixpkgs/pull/325334/), i. e., one PR with one commit for every updated package, since by doing so:

1. We avoid having incompatible versions of hare and harec, for instance, in the chance that one PR is merged and the other not; and
2. We ensure that the Hare packages are working with the new version of Hare --- since Hare's ecosystem doesn't have that much packages on nixpkgs, I've found it better to update them on the same PR
