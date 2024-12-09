From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: make pattern of strMatching accessible
Date: Mon, 09 Dec 2024 16:02:01 +0000
Message-ID: <350467.r2489264679@nixpkgs.nixlore.dev>
In-Reply-To: <350467@nixpkgs.nixlore.dev>
References: <350467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350467#pullrequestreview-2489264679
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After https://github.com/NixOS/nixpkgs/pull/363565, we could make `functor.payload` stable (along with `functor.{binOp,type}`, and kind of `functor.name`), but that's a bit of a separate discussion.

While this doesn't fix a problem related to Nixpkgs (seemingly nobody has ever needed type merging for `strMatching`!), this doesn't break anything and unblocks @hsjobeki with getting access to the pattern for a UI, so I think this is fine to merge :)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
