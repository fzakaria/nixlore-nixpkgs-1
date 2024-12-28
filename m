From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {luaPackages,vimPlugins}: update on 2024-12-28
Date: Sat, 28 Dec 2024 22:43:02 +0000
Message-ID: <368843.c2564523779@nixpkgs.nixlore.dev>
In-Reply-To: <368843@nixpkgs.nixlore.dev>
References: <368843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368843#issuecomment-2564523779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the amount of rebuilds, it would probably open a PR to staging and skip nixpkgs-review

We had this conversation a few times already.
My PoV is that yes, the number of rebuilds is high and would theoretically justify targeting `staging`. However, I think we should still target `master`:
1. All rebuilds are completely trivial (building cost is quite low).
2. Considering the slowness of staging cycles, by the time those updates would reach master, the plugins would already be lagging a lot.

We have been merging such updates to `master` for a while and it doesn't seem to pose problems.
