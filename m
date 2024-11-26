From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Meilisearch module
Date: Tue, 26 Nov 2024 14:37:25 +0000
Message-ID: <359206.r2461730639@nixpkgs.nixlore.dev>
In-Reply-To: <359206@nixpkgs.nixlore.dev>
References: <359206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359206#pullrequestreview-2461730639
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> add meilisearch to systemPackages to facilitate recovering a dump

Makes sense, what is on my to-do list in this context is a script for semi-automatic migration between Meilisearch versions, similar to [PostgreSQL](https://nixos.org/manual/nixos/stable/#module-services-postgres-upgrading).
The only difference is that we have to use/pin different Nixpkgs revisions because we only ever have one Meilisearch version in the repo.

Reviewed-by: bbenno <bbenno@users.noreply.github.com>
