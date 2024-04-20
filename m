From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 5.6.0 -> 5.6.1
Date: Sat, 20 Apr 2024 04:37:12 +0000
Message-ID: <305112.c2067549116@nixpkgs.nixlore.dev>
In-Reply-To: <305112@nixpkgs.nixlore.dev>
References: <305112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305112#issuecomment-2067549116
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we not get it via `fetchzip` or `fetchurl`?

No. Its copyright requirements do not permit redistribution. Providing a binary cache is also an act of redistribution.
There are quite a few similar nix packages, such as `wechat-uos`.

> I am still a bit confused as to how Nix builds it in the CI. There doesn't seem to a fetching mechanism in default.nix.

Nix's CI can't build it.
