From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.7.0 -> 0.7.1
Date: Tue, 17 Dec 2024 20:22:20 +0000
Message-ID: <365942.c2549539873@nixpkgs.nixlore.dev>
In-Reply-To: <365942@nixpkgs.nixlore.dev>
References: <365942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365942#issuecomment-2549539873
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

We decided not to backpack 0.7.0, Hence why the cherry-pick fails for 0.7.1.

Currently 24.11 still has 0.6.x, so those users would still need to manually reset the game/app state before updating.
