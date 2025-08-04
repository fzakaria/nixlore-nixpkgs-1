From: "icetan" <icetan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forge-mtg: 1.6.65 -> 2.0.05
Date: Mon, 04 Aug 2025 09:24:26 +0000
Message-ID: <420657.r3083361109@nixpkgs.nixlore.dev>
In-Reply-To: <420657@nixpkgs.nixlore.dev>
References: <420657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420657#pullrequestreview-3083361109
X-GitHub-Login: icetan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I also made a PR to upgrade `forge-mtg` before checking if someone else had already made a PR :)

Your PR has more fixes than mine so I will close mine.

The only thing I added that is not in this PR is a `passthru.updateScript` that I have put as a suggestion to this review. Do with it what you will, not sure there is even a point in having this kind of auto update script when you might have to re-generate the `no-launch4j.patch` manually but also doesn't hurt.

Good work with this PR!
//Chris
