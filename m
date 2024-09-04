From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: adds maintainer, adds automatic updating
Date: Wed, 04 Sep 2024 13:34:01 +0000
Message-ID: <338768.c2329072823@nixpkgs.nixlore.dev>
In-Reply-To: <338768@nixpkgs.nixlore.dev>
References: <338768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338768#issuecomment-2329072823
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How often does the script get executed? There is supposed to be one release per month based on upstream FAQ. How many times a month will this get a bump - is it worth it?
> 
> Though it seems there was no release on 16th of August, so maybe this is the wrong question.
> 
> Btw. I don't get this issue since update to 0.3.2

I think if we're updating using the latest unstable commit, then the updater bot might only call it when a new release is available according to repology. So it might be a quite manual process. However, this might be a quite hasty decision on my side, which was born out of how the maintainer reacted, giving me no information, etc. etc.

There was no update on the 16th of August, and I assume it was because of "some issue/blocker", as is written in the  FAQ as well.

I still have the issue even on 0.3.2 sadly. But it is much better than it was previously :)

-----

I think as of now, I'll remove the latest commit (bumping it to unstable), and I'll keep myself as maintainer together with @Rutherther of course. I'll keep the update script as well, but it will track the releases, instead of latest commit (also given there happens a lot of commits here and there).

In the future we might decide that it should track the latest commit in the branch, but it might then be a good idea to split it up into a `mautrix-meta` and `mautrix-meta_unstable`, or something along those lines.

Does this sound reasonable?
