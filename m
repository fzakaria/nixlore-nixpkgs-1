From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Fri, 29 Mar 2024 17:16:26 +0000
Message-ID: <300028.c2027512689@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027512689
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably leave a comment to not update to 5.6.0/1 by rrynatm or someone not being aware of this.

Would it be worth, at least temporarily, adding it to the skiplist to avoid the risk of someone accepting a bot-proposed update?

https://github.com/ryantm/nixpkgs-update/blob/main/src/Skiplist.hs
