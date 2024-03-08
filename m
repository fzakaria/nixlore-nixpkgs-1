From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Fri, 08 Mar 2024 22:58:09 +0000
Message-ID: <286267.c1986538954@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#issuecomment-1986538954
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to update everyone on this, I've worked a bit on the eval issue, and it is a bit of a mess because of how the package assumes all of the variants will exist. (Thus it requires a fair amount of reworking to not make that assumption.)

Midterms and a family emergency has eaten up all of my free time recently, which is why I haven't made progress. Spring break is starting soon though, so I should be able to finish this up then.

~~That said, for the sake of getting this tested, I'm going to go ahead and rebase out the adoptopenjdk bump.~~
~~Nevermind, apparently similar to my Firefox fix, I had a commit ready to fix it but hadn't pushed it up. Letting ofborg do its thing.~~
Nevermind nevermind, the fix didn't actually solve it, going back to rebasing out.
