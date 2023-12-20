From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "maintainer-list: drop gm6k"
Date: Wed, 20 Dec 2023 17:21:28 +0000
Message-ID: <275396.c1864856243@nixpkgs.nixlore.dev>
In-Reply-To: <275396@nixpkgs.nixlore.dev>
References: <275396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275396#issuecomment-1864856243
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would not merge a PR with this branch name. EDIT: or at least edit the merge commit message in the github ui before merging

I'm not aware of a possibility to rename branches, so I opened a new PR (https://github.com/NixOS/nixpkgs/pull/275605). Still, I agree that this could have been easily avoided by the committer using the GitHub UI. Therefore, QoS regarding fixing wrongful commits should be measured by the time when the first PR was opened (29 hours ago - although nothing prevented committers from creating a revert commit even before that, as seen here: https://github.com/NixOS/nixpkgs/pull/273332).

It seems notable that merging a commit that circumvented guidelines carefully designed a few months ago to prevent situations like this took no more than 5,5 hours, while fixing that failed for 29 hours by now. Reverting the wrongful commit should not take any meaningful reviewing effort considering that the situation before the commit had already been created by going through our sophisticated review processes and can therefore be assumed to be desirable. The wrongful commit (https://github.com/NixOS/nixpkgs/commit/71d505009b68e8a7ad338be3dc0d67cd21645cb1) however broke various PRs and therefore is highly damaging because it invalidates work put into nixpkgs.
