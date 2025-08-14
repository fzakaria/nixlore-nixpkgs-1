From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: 2.11 -> 2.15
Date: Thu, 14 Aug 2025 18:28:58 +0000
Message-ID: <391309.c3189473192@nixpkgs.nixlore.dev>
In-Reply-To: <391309@nixpkgs.nixlore.dev>
References: <391309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391309#issuecomment-3189473192
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I do not understand r-ryantm enough. I will try to look into letting it successfully update both in one go, but I'd appreciate pointers.

I don't know any examples out of my head either, but you can look into `_experimental-update-script-combinators.sequence` in Nixpkgs. Maybe you find some other packages that needed to do something similar. If you can't make progress, ping me again.

> Please keep in mind that this PR was opened 5 months ago for both libnvme and nvme-cli and had been reviewed before. I kept this PR up to date when new releases where cut. It didn't end up being reviewed again until you did. I think it is important that manually bumping derivations is still a valid and working option.

Absolutely. It's just the reality of Nixpkgs, that due to the big number of PRs, some *will* fall through the cracks. There is even a whole chapter in the Nixpkgs contribution guide about it: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#i-received-a-review-how-do-i-get-it-over-the-finish-line

Also have a look at the very last section: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#nothing-helped

There are various Discourse threads where you can post your PR, such as "ready to review" or "already reviewed", IIRC. There are options to go via Matrix channels to get attention. You can ping someone as you did with me here - eventually, that's totally acceptable, too (although taking the whole message into account, this maybe wasn't the "nicest" way of asking for a merge ;) - but I understand the frustration, no worries). It'd also be fine to just request a review of a committer instead of pinging. If the PR is already reviewed and ready-to-go without investing much time in review, there are many committers who'd merge quickly.

> Is closing the old PR and creating a new one when new versions happen a better choice?

Nope, that's an anti-pattern. Keeping the same PR, updating it, presenting it in the best possible way for drive-by committers to merge immediately without doing another review etc. is the best option. Creating a new PR would be trying to game the system - some people try and its not taken well.
