From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] rbw: 1.10.1 -> 1.10.2
Date: Sun, 26 May 2024 10:31:49 +0000
Message-ID: <313591.c2132169149@nixpkgs.nixlore.dev>
In-Reply-To: <313591@nixpkgs.nixlore.dev>
References: <313591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313591#issuecomment-2132169149
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, if you're backporting bumps it's better to cherry-pick each corresponding bump-commit in order from unstable, so the respective cherry-pick references are correct.

Also, you could consider just applying the patch that fixes your issue (https://github.com/doy/rbw/commit/d158055a551a102916a4e557c3392ba1bba9ab7e ?) using `fetchpatch` to avoid bumping the stable version.
