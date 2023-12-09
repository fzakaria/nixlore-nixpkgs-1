From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Sat, 09 Dec 2023 23:07:09 +0000
Message-ID: <273146.c1848775496@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848775496
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zeuner How do you prefer to proceed? Do you want me to merge this in the time being?

Well, everyone who spoke on it on the offending PR seemed to agree that this shouldn't have been committed without _prior_ consultation of those whose data was to be published. So I don't see any reason why a reverting commit (as the one contained in this PR) would not be committed ASAP.

Regarding the commit history, @vcunat stated it's not possible to squash the offending commits. Technically, this seems implausible considering how often I've been asked to squash my own commits, suggesting that this should also be possible for commits where there is a good reason to not appear publicly anymore. Let alone the fact that this might help against existing GitHub automation that is already in the process of making copies in other branches: https://github.com/NixOS/nixpkgs/pull/273137. Maybe it's less a technical limitation and more a policy thing, which would suggest that whoever is legally responsible for data published under the NixOS name should find a solution. I'm open to whatever is effective in preventing unauthorized data from the offending PR from being processed further. However, should there be no good alternative to force-pushing a clean history, I guess doing it early might be preferable considering the hash-protected nature of git's commit history.
