From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: init lib.stringsWithDeps.textClosureList
Date: Thu, 02 Jan 2025 19:25:25 +0000
Message-ID: <369776.r2528085275@nixpkgs.nixlore.dev>
In-Reply-To: <369776@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776#pullrequestreview-2528085275
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems about right, except for some clarity/precision nits. But given it's an essentially dead thing and features extraordinarily bad naming but toposorting is actually nice to have, why don't we borrow (i.e. upstream) and promote [Home Manager's DAG lib](https://github.com/nix-community/home-manager/blob/master/modules/lib/dag.nix)?
