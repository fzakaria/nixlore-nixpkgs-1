From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/backport: Add checkboxes for acceptable and unacceptable changes
Date: Mon, 06 May 2024 14:47:11 +0000
Message-ID: <309032.c2096212882@nixpkgs.nixlore.dev>
In-Reply-To: <309032@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032#issuecomment-2096212882
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broadly gets my approval.

As I was mentioning in matrix, I think there's a need to add a sentence or two on what the "point" of a stable branch is so we're not just laying down arbitrary rules, but communicating the _intent_ behind them. A small "manifesto" if you will. I think the nub of the issue is that any upgrades pushed through the stable channel will, for most users, be "surprise" upgrades which they won't be able to prepare for in advance. No ability to workaround new version incompatibilities or new bugs, and no ability to take precautions beforehand e.g. taking backups for upgrades that may cause data loss. Any "Upgrade notes" from upstream authors' changelogs will not get seen by a user tracking the stable branch.

Explaining it like this better addresses the common conception that "stability is just for servers" and anything else is fair game.

This is a tangential thought though and probably belongs as a separate PR.
