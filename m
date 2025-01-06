From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Mon, 06 Jan 2025 12:34:17 +0000
Message-ID: <353386.c2573023117@nixpkgs.nixlore.dev>
In-Reply-To: <353386@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#issuecomment-2573023117
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd appreciate if someone could tell me or point to a resource on how to properly do the rebase/merge, since I accidentally mass pinged dozens of people last time I tried.

From a comment in the original PR:
> For the next time, remember to set your PR to draft status before rebasing. In draft status, you can preview the list of maintainers that are about to be requested for review, which allows you to sidestep this issue. Setting your pull request to draft prior to rebasing is strongly recommended.

Also, the [commit that triggered the mass pinging](https://github.com/NixOS/nixpkgs/compare/3acd82ec74439dbde009875534c26689428328a0..b671ebac3fbe1fb304b7abbafbe285b9d01d1170) changed a lot of code outside of the PR's scope which is why that happened. If you rebase to catch up with `master` which you're targeting, you should be fine. Just double check before pushing to make sure you're not accidentally modifying code you don't want to :)
