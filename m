From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: add 'database.createLocally'
Date: Wed, 27 Nov 2024 15:47:11 +0000
Message-ID: <359563.c2504208994@nixpkgs.nixlore.dev>
In-Reply-To: <359563@nixpkgs.nixlore.dev>
References: <359563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359563#issuecomment-2504208994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should _probably_ live behind an option? Should we go full `setupPostgresqlDB`, to also configure the DB?

Other services name it like `services.mastodon.database.createLocally` or `services.miniflux.createDatabaseLocally`. Please use something similar
