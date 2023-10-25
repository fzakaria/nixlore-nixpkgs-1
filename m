From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Wed, 25 Oct 2023 22:17:33 +0000
Message-ID: <262790.c1780133636@nixpkgs.nixlore.dev>
In-Reply-To: <262790@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#issuecomment-1780133636
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the commits should be squashed into a single bigger `nixos/sudo: refactor` commit.

In principle, the squashing can happen at merge time.
In practice, I'm not so sure a squash merge is the best idea here, considering that `sudo` is a module that should receive a lot of scrutiny, and being able to find from the git history *why* a given change was made is a pretty important capacity.

To be clear, that's not an hypothetical concern: when I started working on the `sudo` module, there were *so many* questions I could only answer that way, including cases where the in-line comments were straight-up wrong (and I could only be sure by finding the commit which should have updated the comment but didn't, etc.)

I'll still see if there are commits within the PR that would make sense to squash together though.
PS: Done so for a handful of commits that grouped neatly in terms of that they do.
