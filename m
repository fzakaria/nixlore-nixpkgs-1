From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Sun, 06 Jul 2025 07:56:36 +0000
Message-ID: <422796.r2991061688@nixpkgs.nixlore.dev>
In-Reply-To: <422796@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#pullrequestreview-2991061688
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A couple of general must-haves:
0. PLEASE, read the docs linked in the last checklist item. There you'll find commit conventions and Nix code suggestions.
1. Separate your edits into commits, in such an order, that in every single one Nixpkgs evaluates successfully (maintainers first ofc).
2. And pay attention to the CI and fix whatever it doesn't like.
