From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flasgger: fix build
Date: Thu, 20 Mar 2025 12:18:29 +0000
Message-ID: <391322.c2740271740@nixpkgs.nixlore.dev>
In-Reply-To: <391322@nixpkgs.nixlore.dev>
References: <391322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391322#issuecomment-2740271740
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, what is the policy for changes like this? It is a mass-rebuild, but the current state on `master` is inconsistent (i.e. hydra is, technically, cache-poisoned at the moment) and broken.

So, does this go to `master`? To `staging`?
