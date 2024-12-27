From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aegisub: 3.3.3 -> 3.4.0
Date: Fri, 27 Dec 2024 12:07:18 +0000
Message-ID: <359027.c2563638525@nixpkgs.nixlore.dev>
In-Reply-To: <359027@nixpkgs.nixlore.dev>
References: <359027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359027#issuecomment-2563638525
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I feel a little strange about what happened to this PR while I was gone.

The new upstream is the TypesettingTools fork, which I already considered while making this PR. It’s definitely what we should be using in the long run, and I’m glad that the Aegisub ecosystem is finally converging on one repository. However, as the blog post itself says, it does not include all the changes from arch1t3cht’s fork yet:

> The goal was to just cut a release that builds on modern systems, which by itself was more than enough work. Further releases will include actual features and more normal changelogs.

> arch1t3cht has done a great job of running the primary fork used over the past few years, and now has commit access in TypesettingTools so that he can work out of a more centralized repository. We’d love to get all the work done across various forks back into the mainline repository, so please send PRs!

The arch1t3cht fork is still *hundreds* of commits ahead of the TypesettingTools repository, and the only changes to the latter since I opened this PR were some bug fix commits. I think the correct thing to do here is to continue to use arch1t3cht’s fork for now, for the reasons I gave in the original PR message, and then switch to the TypesettingTools repository in a release or two once it has absorbed a meaningful amount of the functionality in the fork. Mostly though it just feels a little odd for my PR with the explicit intent of switching to the arch1t3cht fork for now to get reused for this – I wouldn’t mind if this one had been closed in favour of a PR taking the alternate approach.
