From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tigerbeetle: 0.15.3 -> 0.16.2, add darwin
Date: Tue, 17 Sep 2024 20:30:28 +0000
Message-ID: <342564.c2356864573@nixpkgs.nixlore.dev>
In-Reply-To: <342564@nixpkgs.nixlore.dev>
References: <342564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342564#issuecomment-2356864573
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nwjsmith, can you take a look at #332867 instead? I had opened that a while ago to bump TB, but haven't received a review. I don't want to upgrade from 0.15.3 directly to 0.16.2 because the oldest upgradable replica version for 0.16.2 [is 0.15.4](https://github.com/tigerbeetle/tigerbeetle/releases/tag/0.16.2) (meaning you can't directly upgrade from 0.15.3 to 0.16.2). If I get a review on the bump to 0.15.5 (or anything up to 0.16.1 really), we can then let the automated update stuff help us bump the version further.

#332867 also changes how TB is distributed on Nixpkgs, which would make the docs still valid (per your comment on #332899).

btw, thank you for the interest in being a maintainer! Regardless of which PR we choose to go with, I'll definitely accept the help :)
