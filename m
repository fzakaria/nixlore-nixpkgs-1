From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 17:32:30 +0000
Message-ID: <353158.c2453056692@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453056692
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we remove it, people that missed it before, need to upgrade their postgres on the old stable but at least they notice it before starting the upgrade.

I mean, it's understandable that this happens by accident when relying on the stateVersion, but this is not the case here. Unless you explicitly pinned to postgresql_12, you didn't end up with a machine using it. And in that case I think it's a fair expectation that administrators of such systems also monitor how long they can do this (obviously we'll need a release-notes entry -- if somebody doesn't read those at all, they will run into more trouble anyways I'd argue).

> In any case I don't think it hurts to wait another week with the removal. A removal doesn't cause any rebuilds.

Fine by me.
I'll remove postgresql_12 on this branch then and update the release notes accordingly (also our versioning policy). The PR will be marked as draft until postgresql_12 has its update. Does that sound reasonable?
