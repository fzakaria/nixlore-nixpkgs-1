From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell.nix: include gh in the default shell
Date: Mon, 24 Mar 2025 19:23:53 +0000
Message-ID: <392828.c2749181663@nixpkgs.nixlore.dev>
In-Reply-To: <392828@nixpkgs.nixlore.dev>
References: <392828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392828#issuecomment-2749181663
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant bit: https://github.com/Mic92/nixpkgs-review/blob/df034b59d756e80d30532d0756809d4536307098/nixpkgs_review/cli/pr.py#L48-L56

Technically, should still be usable... should just fallback to the old behavior of always evaluating locally. But, is a better experience (much better) with using the results from CI.
