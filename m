From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/karakeep: expose meilisearch dumpless upgrades
Date: Mon, 23 Jun 2025 04:33:10 +0000
Message-ID: <418146.c2994884671@nixpkgs.nixlore.dev>
In-Reply-To: <418146@nixpkgs.nixlore.dev>
References: <418146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418146#issuecomment-2994884671
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the user uses meilisearch for something else and has explicitly turned of dumplessUpgrades that's respected. (Could still surprise someone but I suppose that's unlikely.

i also think this is a better approach since karakeep doesn't officially support this method yet (they will when its out of experimental in meilisearch).

> @HritwikSinghal: Sorry, my initial change just added the option, and not the config. That's fixed now, and dumplessUpgrade now defaults to true. 

no worries :) , thanks for updating.
