From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 09:47:30 +0000
Message-ID: <396168.c2781335909@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781335909
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ah! That's valuable context, please mention these in the PR description in the future, if not making it part of the same PR. Trying to land these without any interlinking makes it hard to understand the global context of things, and this really is something that should probably better be landed as a whole.
> > I'd propose cherry-picking these commits into this PR, and closing the other two, so it can be reviewed as a whole.
> 
> One of those PR's came after this one but another before so couldn't really mention both when opening. Though, I kinda feel like these PR's shouldn't fully depend on each other not should it make a monolithic PR. I've had monolithic PR's stall out as they're difficult to get people to review it.

Adding selinux-refpolicy technically could be its own PR, but the other one does add code with a TODO referring to this PR, so at least these two should be batched together, and ideally coming with a VM test.
