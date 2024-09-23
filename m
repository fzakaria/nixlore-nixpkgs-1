From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.70.4 -> 0.71.1
Date: Mon, 23 Sep 2024 08:45:26 +0000
Message-ID: <343912.r2321509487@nixpkgs.nixlore.dev>
In-Reply-To: <343912@nixpkgs.nixlore.dev>
References: <343912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343912#pullrequestreview-2321509487
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your contribution. Would you remove `rec` (ref: https://nix.dev/guides/best-practices#recursive-attribute-set-rec) and `with lib;` (https://github.com/NixOS/nixpkgs/issues/208242) ? Besides, lgtm.
