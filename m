From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: use meilisearch_1_11 for stateVersion below 25.05
Date: Wed, 21 May 2025 16:01:02 +0000
Message-ID: <409336.c2898486338@nixpkgs.nixlore.dev>
In-Reply-To: <409336@nixpkgs.nixlore.dev>
References: <409336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409336#issuecomment-2898486338
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when we should remove it ? (After 25.11 is released, after that the experimental upgrade flag will be used)

That's a very good question, do you happen to know what upstream's policy is on supporting old minor versions? Do they still receive security fixes, and if so, for how long?

If there is no clear policy, I'll add a `lib.warn` to the branch so people know they have to upgrade before 25.11 is released and then we can remove it from unstable in a few months.
