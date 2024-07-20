From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud28: 28.0.7 -> 28.0.8, nextcloud29: 29.0.3 -> 29.0.4
Date: Sat, 20 Jul 2024 10:49:45 +0000
Message-ID: <328171.r2189906961@nixpkgs.nixlore.dev>
In-Reply-To: <328171@nixpkgs.nixlore.dev>
References: <328171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328171#pullrequestreview-2189906961
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Change itself is OK.

There's one unresolved question though: what do we do with stable?
Due to recent (suspected) regressions in the app-update script, we'll need to decide what we do with stable (context: https://github.com/NixOS/nixpkgs/pull/326947#issuecomment-2241081429)

* do we accept nightly apps on stable (I'd disagree).
* will the PR author create another PR for all supported stable versions of NixOS doing a manual app-update there? We can also resolve the conflicts once and get automatic backports back, but first we need to resolve the first part.

I don't want this to get buried behind a "cannot backport due to merge conflicts" message from GHA that everyone will ignore, hence "Requesting changes" until this is solved.
