From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: 0.4-unstable-2024-09-15 -> 0.5
Date: Fri, 08 Nov 2024 17:57:11 +0000
Message-ID: <354326.c2465439604@nixpkgs.nixlore.dev>
In-Reply-To: <354326@nixpkgs.nixlore.dev>
References: <354326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354326#issuecomment-2465439604
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize now also that either way the issue isn't caused by upgrading this package anyways. Like, the old version is broken already. I didn't open a PR because `broken -> broken` felt unproductive, but if you observe the package as working in its current state, then there's no reason to prolong this PR (since at any rate, it definitely doesn't make the package more broken *and* it does work for you)
