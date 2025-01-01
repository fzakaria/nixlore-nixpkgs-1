From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Wed, 01 Jan 2025 13:30:17 +0000
Message-ID: <357053.c2567010782@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2567010782
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry if I contributed to any of the complication :)

I think I used the wrong wording here, all good!
With this patch we have a single place that needs to cover the .attrs.sh vs. NIX_ATTRS_SH_FILE case (that I'm responsible for since I messed up the very first patch for that and it wasn't noticed for quite a while - hence there's a bunch of Nix minors being broken in that regard). For me, the current solution is good enough to not invest energy in discussing a big minver bump that I'd expect given past experiences of efforts trying to drop 2.3 (my personal expectation is that most opposition will come from 2.3 being dropped).

That being said, I do think your approach is reasonable and I'd be in favor of such a change.
