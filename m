From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: specify temp Nix store for Nix commands
Date: Thu, 19 Jun 2025 13:22:03 +0000
Message-ID: <418153.r2943005649@nixpkgs.nixlore.dev>
In-Reply-To: <418153@nixpkgs.nixlore.dev>
References: <418153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418153#pullrequestreview-2943005649
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Judging by the number of rebuilds.. this change proposed here seems to throw off the comparison between master branch and the PR. No attrpaths match anymore, thus *everything* is supposedly rebuilt. Thus, I'd say this doesn't work as is.
