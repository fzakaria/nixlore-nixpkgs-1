From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{libeufin,roundcube,immich}: fix postgresql.package regression
Date: Wed, 06 Aug 2025 11:16:37 +0000
Message-ID: <418514.c3159735644@nixpkgs.nixlore.dev>
In-Reply-To: <418514@nixpkgs.nixlore.dev>
References: <418514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418514#issuecomment-3159735644
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgadmin is broken because of this. Also a new grep also reveals:


fixed in this PR:
- libeufin
- roundcube
- immich

previously fixed:
- mastodon
- discourse

broken:
- pgadmin

dont need fix (by OP):
- taler
- oddo
- dependecy-track
- froide-govplan
- keycloack

uncertain:
- peertube
- onlyoffice
- hydra
- akkoma
- mobilizon
- gitlab
- weblate
- postgresql-backup
- gammu-smsd
- borgmatic
- miniflux
- part-db
