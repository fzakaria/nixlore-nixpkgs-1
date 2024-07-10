From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix build
Date: Wed, 10 Jul 2024 22:40:03 +0000
Message-ID: <325968.c2221646598@nixpkgs.nixlore.dev>
In-Reply-To: <325968@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968#issuecomment-2221646598
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You brought some `master` commits in, looks like it’ll need a rebase (or wait until the next `master` → `staging` merge?).

Sorry about that, I should've rebased onto staging before switching the base branch.

That said it would probably be good to wait for master to be merged back into staging, since I can't re-enable the tests in packages if they haven't been disabled yet, but I can fix that later.
