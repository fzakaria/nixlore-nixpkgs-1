From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-plus-plus: 1.3.7 -> 1.3.10
Date: Mon, 27 Nov 2023 10:41:50 +0000
Message-ID: <270388.c1827580529@nixpkgs.nixlore.dev>
In-Reply-To: <270388@nixpkgs.nixlore.dev>
References: <270388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270388#issuecomment-1827580529
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is acceptable to backport to 23.11 (I would keep 23.05 as is) in this case, since redis-plus-plus is unused within nixpkgs (i.e. won't introduce new errors) and 23.11 was only recently branched-off and is not yet released.
