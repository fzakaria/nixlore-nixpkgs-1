From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pahole: 1.26 -> 1.27
Date: Thu, 01 Aug 2024 19:37:43 +0000
Message-ID: <319160.c2263827617@nixpkgs.nixlore.dev>
In-Reply-To: <319160@nixpkgs.nixlore.dev>
References: <319160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319160#issuecomment-2263827617
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PedroHLC doh, sorry... I wish he'd just tagged a fix release instead of posting patches like this :/

especially since on https://github.com/acmel/dwarves/issues/53 someone commented the other patch was enough..

I've just opened https://github.com/NixOS/nixpkgs/pull/331589 - if you could confirm it works manually that'd be great.
Long term I agree a test would be welcome, the bpf nixos test builds the regular kernel as a dependency but we could use a minimal clang kernel build test. Heck, I can't even build a kernel on my machines because we have way too many modules enabled, I need to figure out how to build a minimal virt kernel so I can run these tests properly... but at least ofborg would build it for now!
