From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osmium-tool:_1.17.0_=E2=86=92_1.18.0?=
Date: Wed, 19 Mar 2025 09:55:55 +0000
Message-ID: <391155.c2735988451@nixpkgs.nixlore.dev>
In-Reply-To: <391155@nixpkgs.nixlore.dev>
References: <391155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391155#issuecomment-2735988451
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider replacing `maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ das-g ]);` with `maintainers = lib.teams.geospatial.members;`, since you are in geospatial team anyway.

While I'm in [`@NixOS/geospatial`](https://github.com/orgs/NixOS/teams/geospatial), I'm (since PR #288118) not anymore in `lib.teams.geospatial`, as the latter caused me to get too many notifications about packages I know nothing about and don't have time for.
