From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 15 May 2024 10:48:11 +0000
Message-ID: <290715.c2112177841@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2112177841
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not necessarily a blocker but this would be a nice-to-have: 

[`pnpm server --lock --store-dir "${pnpmDeps?}" start`](https://pnpm.io/cli/server) should enable subsequent pnpm calls (during development) to re-use the pnpm cache from the nix store. I'm not sure whether the cache created by this derivation _should be_ compatible with this command (different purposes) but it is worth being explicit that this is a non-goal.
