From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Thu, 19 Dec 2024 19:11:33 +0000
Message-ID: <303849.c2555587458@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2555587458
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can imagine that eval'ing all these cross package sets in one expression could be a problem, since each one does instantiate a lot of stuff and require a lot of memory individually. Perhaps it would be necessary to test these in separate expressions/invocations of the interpreter? Is that possible?

We would have the same issue in hydra, so it would be good, if we can avoid this somehow.
