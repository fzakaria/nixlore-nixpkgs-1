From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/karakeep: expose meilisearch dumpless upgrades
Date: Sun, 22 Jun 2025 20:21:39 +0000
Message-ID: <418146.c2994428924@nixpkgs.nixlore.dev>
In-Reply-To: <418146@nixpkgs.nixlore.dev>
References: <418146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418146#issuecomment-2994428924
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HritwikSinghal: Sorry, my initial change just added the option, and not the config. That's fixed now, and dumplessUpgrade now defaults to true. If the user uses meilisearch for something else and has explicitly turned of dumplessUpgrades that's respected. (Could still surprise someone but I suppose that's unlikely.
