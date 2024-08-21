From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2024-07-09 -> 2024-08-20
Date: Wed, 21 Aug 2024 05:04:24 +0000
Message-ID: <336192.r2249724337@nixpkgs.nixlore.dev>
In-Reply-To: <336192@nixpkgs.nixlore.dev>
References: <336192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336192#pullrequestreview-2249724337
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Already running ~this with fetchpatch'ed commits so I'm pretty sure this all works. Most changes are in tests anyway and happy to see ofborg seems to have passed at once (Darwin doesn't matter since it's not supported by hydra anyway).

Glad that we can remove some downstream hacks now, it was about time 🙂.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
