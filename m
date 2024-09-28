From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: remove `with lib;`
Date: Sat, 28 Sep 2024 17:34:42 +0000
Message-ID: <343474.r2335382114@nixpkgs.nixlore.dev>
In-Reply-To: <343474@nixpkgs.nixlore.dev>
References: <343474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343474#pullrequestreview-2335382114
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It doesn't evaluate: you missed `optionalString` at line 16,23,26. Anyway, at this point I would also do `lib.mkOption` and `lib.types`.

In general I think these sort of "cosmetic" changes are not worth all the merge conflicts and confusing `git blame`, but I guess it's ok for this module.
