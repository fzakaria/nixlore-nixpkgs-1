From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix version
Date: Fri, 15 Mar 2024 15:03:00 +0000
Message-ID: <296121.c1999857109@nixpkgs.nixlore.dev>
In-Reply-To: <296121@nixpkgs.nixlore.dev>
References: <296121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296121#issuecomment-1999857109
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t feel like the guidelines properly address this situation. This is not unstable, this is not an arbitrary commit chosen by us to bump to for some specific reason. These commits fix real issues identified by upstream. 

Upstream considers this the same release, and their current flow backports select commits into a branch for the release. I’ve already had multiple discussions with them about properly tagging these as releases, and my understanding is that this will happen in future releases. https://github.com/kanidm/kanidm/issues/2516 Unfortunately we’re not in the future yet, and needed to pull in changes that fix upgrades to this version for current users. 

If we are going to change the version then I’d much prefer @yu-re-ka’s suggestion as again, unstable is the wrong label. We may also need to update the guidelines, but I refuse to accept that there is no flexibility.
