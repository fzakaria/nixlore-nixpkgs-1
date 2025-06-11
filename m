From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/reviewers: actually ping maintainers when undrafting
Date: Wed, 11 Jun 2025 10:11:18 +0000
Message-ID: <415680.c2962066462@nixpkgs.nixlore.dev>
In-Reply-To: <415680@nixpkgs.nixlore.dev>
References: <415680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415680#issuecomment-2962066462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The weird thing was that most of the time workflow changes _could_ be pushed, but occasionally we would see this error.

Interesting. Same here. One observation: The file that was complained about for nixvim was https://github.com/nix-community/nixvim/blob/main/.github/workflows/update.yml. Both this file and the error here have in common, that they run scheduled / dispatched workflows. Maybe it only acts up for those.

Since I only rarely update the periodic-merge workflows, this would explain the seemingly random occurrences.
