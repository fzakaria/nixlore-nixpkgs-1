From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Sat, 07 Dec 2024 23:06:24 +0000
Message-ID: <357053.r2486696380@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#pullrequestreview-2486696380
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change is a very good idea and I like it.
I can run some tests tomorrow on it and see if I can backport the NIX_ATTRS_*_FILE stuff in a minimal fashion to 2.3.

Until then, we should fix up the two remaining places where we only check for NIX_ATTRS_SH_FILE I'd argue.

Does this make sense?
