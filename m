From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Wed, 11 Dec 2024 21:23:39 +0000
Message-ID: <357053.c2537221031@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2537221031
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, let's try bumping it then. We should ping relevant parties (all Nix implementations) in the PR doing that and give plenty of time to react.

We could also consider somehow making the distinction between "version needed for eval" and "version needed for building", because we'll leave the former at 2.3, but the latter will be 2.15.
