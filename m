From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "roc-toolkit: 0.3.0 -> 0.4.0"
Date: Sun, 23 Jun 2024 20:37:40 +0000
Message-ID: <322029.c2185317173@nixpkgs.nixlore.dev>
In-Reply-To: <322029@nixpkgs.nixlore.dev>
References: <322029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322029#issuecomment-2185317173
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case, I'd rather see the upstream fix cherry-picked into staging, 

I just tested the proposed patch and `nixosTests.installed-tests.pipewire` still errors.
I don't have a solution at hand. And I'm out of time.

> instead of forcing yet another mass rebuild on master for a generally uncommon use case.

I get the problem.

I'm not sure what to do then.

Revert to staging? Do nothing?
