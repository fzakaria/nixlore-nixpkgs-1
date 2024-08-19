From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: re-enable a few tests that are fixed upstream
Date: Mon, 19 Aug 2024 15:02:53 +0000
Message-ID: <335817.r2245797870@nixpkgs.nixlore.dev>
In-Reply-To: <335817@nixpkgs.nixlore.dev>
References: <335817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335817#pullrequestreview-2245797870
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Due to the number of rebuilds, this needs to target staging.

1. Mark as draft.
2. Move the base branch to staging
3. `git rebase -i staging` (making sure to strip any commits that aren't part of this PR)
4. `git push --force-with-lease`
5. See that the commits and PR look appropriate, i.e. you aren't about to ping a large number of people.
6. Mark as ready for review.

Note that the version of Git on staging is 2.46.0 after https://github.com/NixOS/nixpkgs/pull/331223.
