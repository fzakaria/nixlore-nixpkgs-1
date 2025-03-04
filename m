From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add configurePostgres option
Date: Tue, 04 Mar 2025 22:24:10 +0000
Message-ID: <386877.r2659202473@nixpkgs.nixlore.dev>
In-Reply-To: <386877@nixpkgs.nixlore.dev>
References: <386877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386877#pullrequestreview-2659202473
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I see the purpose and usage of `configureNginx`, but there seems to be only exactly 1 other usage of the same `configurePostgresql` pattern in all of nixpkgs (weblate). Also didn't find any instances of `configure$OtherPopularDB` (mysql, mariadb, sqlite).

This, together with the fact that this PR minus its new option is very simple config without any logic besides the feature flag, makes me believe that this should best live in documentation and/or down stream.

If you believe it's a good idea, please provide some reasoning why. It should at least keep the DB name customizable IMO.
