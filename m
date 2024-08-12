From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should we run `.../node-packages/generate.sh` in batches instead of on every new package?
Date: Mon, 12 Aug 2024 18:30:08 +0000
Message-ID: <322064.c2284661291@nixpkgs.nixlore.dev>
In-Reply-To: <322064@nixpkgs.nixlore.dev>
References: <322064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322064#issuecomment-2284661291
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> node2nix doesn't support running this in batches or parallel.

Yes, I'm aware.

> ## Proposal
> Run node-packages/generate.sh on a weekly (or other time period) basis (either manually or automatically), instead of instructing developers to run it when adding a new package.

But I agree that we should probably freeze the package set (except for package removals).
