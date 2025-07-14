From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.evaluate: 0.4.4 -> 0.4.5
Date: Mon, 14 Jul 2025 14:30:47 +0000
Message-ID: <424391.r3016610656@nixpkgs.nixlore.dev>
In-Reply-To: <424391@nixpkgs.nixlore.dev>
References: <424391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424391#pullrequestreview-3016610656
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM; all failing packages are currently failing on Hydra except `python31xPackages.sentence-transformers`, which was recently fixed. Expression could use some minor cleanup e.g. removal of pythonOlder "3.7" lower bounds but can be done in another PR.

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
