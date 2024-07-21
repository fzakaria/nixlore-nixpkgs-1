From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud28: 28.0.7 -> 28.0.8, nextcloud29: 29.0.3 -> 29.0.4
Date: Sun, 21 Jul 2024 18:00:06 +0000
Message-ID: <328171.c2241727772@nixpkgs.nixlore.dev>
In-Reply-To: <328171@nixpkgs.nixlore.dev>
References: <328171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328171#issuecomment-2241727772
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see an issue with backporting all changes. We can exclude the change to the update script if you want.

Given my current knowledge of what's up I'd suggest to:

* merge and backport only the nextcloud package updates (would you mind filing a follow-up PR for that?).
* get the situation about the app-update resolved and backport all app-updates in a single PR.

Does that sound reasonable?
