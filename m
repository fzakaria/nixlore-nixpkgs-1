From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbqn: 0.8.0 -> 0.9.0
Date: Mon, 21 Apr 2025 22:04:32 +0000
Message-ID: <393072.r2782325628@nixpkgs.nixlore.dev>
In-Reply-To: <393072@nixpkgs.nixlore.dev>
References: <393072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393072#pullrequestreview-2782325628
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a PR with just the update (#400662) and will merge that as soon as CI passes, thanks. I think that change should be uncontroversial.

I don't really have an opinion on using `fetchSubmodules`, though actually using `git` for fetching can be slow and brittle – not sure. Maybe @AndersonTorres can describe why they implemented it as they did and whether it should or should not be changed?

I don't like moving cbqn to by-name, it doesn't really make sense for this sort of thing and makes the bootstrapping wiring-up in `all-packages.nix` even more confusing.
