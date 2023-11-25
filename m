From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhs2tex: Set non-stringly license
Date: Sat, 25 Nov 2023 16:42:24 +0000
Message-ID: <269931.r1749213671@nixpkgs.nixlore.dev>
In-Reply-To: <269931@nixpkgs.nixlore.dev>
References: <269931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269931#pullrequestreview-1749213671
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We should probably teach cabal2nix to emit attrsets instead of strings for "unknown" licenses, but maybe a more specific license also makes sense if known.

Reviewed-by: ncfavier <ncfavier@users.noreply.github.com>
