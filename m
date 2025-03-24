From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Mon, 24 Mar 2025 14:06:27 +0000
Message-ID: <391087.c2748252028@nixpkgs.nixlore.dev>
In-Reply-To: <391087@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#issuecomment-2748252028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

We should do a manual backport as well to avoid merge conflicts when backporting python packages.
