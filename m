From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: Support `system.nix` by default
Date: Sun, 25 Aug 2024 01:40:00 +0000
Message-ID: <333788.c2308613125@nixpkgs.nixlore.dev>
In-Reply-To: <333788@nixpkgs.nixlore.dev>
References: <333788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333788#issuecomment-2308613125
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly https://github.com/NixOS/nixpkgs/pull/327740 seemed fine to me. I guess it would be best to have this PR first though. I'm unfortunately a bit low on time right now, so I'd appreciate if you could help out!

In particular I think this PR should get done before the release in ~2 months, because I don't think the current behavior regarding `default.nix` is great, and we'd be locking that into stable :sweat:
