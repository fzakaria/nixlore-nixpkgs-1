From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "treewide: remove usage of deprecated apple_sdk framework stubs"
Date: Mon, 21 Apr 2025 22:46:50 +0000
Message-ID: <400565.c2819651591@nixpkgs.nixlore.dev>
In-Reply-To: <400565@nixpkgs.nixlore.dev>
References: <400565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400565#issuecomment-2819651591
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be addressed by 8be10d8041af3735c039e74b8fd51dc59f78a8da.

> when the temporary merge is successful

IIRC the merge will fail even when git can automatically solve the conflict, so these things are unfortunately sort of unavoidable with how haskell-updates works at the moment.

> We had 6 months of deprecation

I must say that I've only heard of this change a few days ago…
