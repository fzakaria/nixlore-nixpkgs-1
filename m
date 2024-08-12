From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Mon, 12 Aug 2024 23:44:57 +0000
Message-ID: <334243.c2285083271@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2285083271
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would using `sw_vers` be a problem for caching derivations?

More context: https://github.com/NixOS/nixpkgs/pull/306546#issuecomment-2284484876

It is indeed impure to use different code for different system versions.  Any thoughts from @NixOS/darwin-maintainers ?
