From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dependency-track: fix nginx config for frontend
Date: Wed, 23 Apr 2025 13:33:48 +0000
Message-ID: <393041.r2787347089@nixpkgs.nixlore.dev>
In-Reply-To: <393041@nixpkgs.nixlore.dev>
References: <393041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393041#pullrequestreview-2787347089
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for linking the official config. Looks good.

There is also a `sub_filter` rewrite and error page handling in the official example. Not required to fix the current issues (no need to change anything in this PR), but do we need/want those eventually? I have not seen any errors with our setup :grin:

Reviewed-by: snue <snue@users.noreply.github.com>
