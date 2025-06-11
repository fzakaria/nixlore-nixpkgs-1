From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: fix build in CI
Date: Wed, 11 Jun 2025 08:02:02 +0000
Message-ID: <415719.r2916023898@nixpkgs.nixlore.dev>
In-Reply-To: <415719@nixpkgs.nixlore.dev>
References: <415719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415719#pullrequestreview-2916023898
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should've tested the aliases more thoroughly. It didn't occur that they may affect the docs and not be picked up by CI (possibly due to the new approach in https://github.com/NixOS/nixpkgs/pull/412102).

Most of this PR seems like general cleanup, unless I'm missing how it helps with the issue?
EDIT: Ah, I see you split that into separate commits. Sure.
