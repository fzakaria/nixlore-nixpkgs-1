From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Wed, 18 Dec 2024 15:49:31 +0000
Message-ID: <362278.c2551672483@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2551672483
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backport will probably have to be done manually.

We could also opt to not backport the tree-wide (as the Nix files still work) but that'd necessitate every update backport for dotnet packages to be backported manually.

Given that we have nearly perfect QA for this (eval is the same), I don't see a great risk.
