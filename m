From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 11:54:24 +0000
Message-ID: <281192.c1983353108@nixpkgs.nixlore.dev>
In-Reply-To: <281192@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#issuecomment-1983353108
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the requested changes, updated to 0.2.1, as well as incorporated some changes from the other PR that were missing from here.
Additionally, the patch 0002 is not needed anymore apparently, so I've removed it.

I've ran `nix-build -A nixosTests.pgvecto-rs.postgresql_14` locally and it passed the tests.

Let me know if any other change in needed, otherwise I'll squash these commits into the other ones.
