From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Thu, 26 Jun 2025 18:23:12 +0000
Message-ID: <419838.c3009430710@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3009430710
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure what's happening here is a variety of unrelated bugs at this point. linux-firmware tags are really not "tested" that much, they're just tagged every once in a while.

What I mean by "test" is that official tagged releases are actually used by unstable users and potentially other distros. We have more real world reports on if it works (obviously we are talking about minimal usability here) or not.

Every update introduces some changes with unforseen side-effects, especially in consideration of amdgpu's worrying quality control. While delivering the updates, I wonder if we might, to some extent, limit the frequencies these possibilities are introduced i.e. limit ourselves to a set of tags (namely "official" releases), and prefer revert instead of bumping forward to random date tags.

Just personal opnion. Maybe "unstable should be unstable" and we should understandably be more aggressive on this.
