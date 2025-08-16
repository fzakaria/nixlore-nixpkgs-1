From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/karakeep: expose meilisearch dumpless upgrades
Date: Sat, 16 Aug 2025 11:27:36 +0000
Message-ID: <418146.c3193601414@nixpkgs.nixlore.dev>
In-Reply-To: <418146@nixpkgs.nixlore.dev>
References: <418146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418146#issuecomment-3193601414
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, its now `services.meilisearch.settings.experimental_dumpless_upgrade`. see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/search/meilisearch.nix#L85C46-L85C75
