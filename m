From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: 2024-06-01 -> 2024-07-02
Date: Tue, 02 Jul 2024 21:56:54 +0000
Message-ID: <323864.c2204521682@nixpkgs.nixlore.dev>
In-Reply-To: <323864@nixpkgs.nixlore.dev>
References: <323864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323864#issuecomment-2204521682
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be fine if `chromium` were commented out so it could at least serve as a suggestion to a human.

But then we run into `haskellPackages.re2`, which presumably requires a ghc build.

It might be worth stopping ofborg from attempting any `passthru.tests` builds on staging at all. Or perhaps having a hard block on specific packages like `chromium`.
