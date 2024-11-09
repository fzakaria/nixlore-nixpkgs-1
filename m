From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lean4: 4.10.0 -> 4.13.0
Date: Sat, 09 Nov 2024 09:16:34 +0000
Message-ID: <351485.c2466141092@nixpkgs.nixlore.dev>
In-Reply-To: <351485@nixpkgs.nixlore.dev>
References: <351485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351485#issuecomment-2466141092
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @jthulhu, thanks very much for the pull request! However, I'd prefer Lean to be updated one version at a time, so that hopefully each version ends up in cache.nixos.org, for the sake of Lean projects that don't use the very latest version of Lean (as originally discussed [here](https://github.com/NixOS/nixpkgs/pull/331445#issuecomment-2335143842)). 

Makes sense. I've done a batch update because last time I updated Lean in nixpkgs, from 4.7.0 to 4.8.0, my PR was subsumed (months later) by one that directly updated to 4.9.0 ([link](https://github.com/NixOS/nixpkgs/pull/315386#issuecomment-2221077993)) so I thought this was the policy. In the future, I'll stick with one PR per Lean version.

> I apologise for it currently being a bit behind the latest version, but updating one version at a time should be better in the long term for projects that may need `4.11` or `4.12`. Hopefully we can get all these merged fairly soon. 😃

About that, it is slightly annoying for me that it takes so much time to merge Lean PRs into nixpkgs, because it takes more time for them to be merged than for Lean to get updated, so in practice, I always have to build Lean locally, which is a bit of a pain.  I was wondering if there was anything I could do to help speed this up? I could volunteer for being a maintainer for the `lean4` package, since I *de facto* already maintain my fork of nixpkgs to have the latest version of Lean available as soon as I need it (which is usually much earlier than in nixpkgs), but I'm not sure that's the bottleneck: so far, none of my PRs for updating Lean have been merged, because they turned out to be redundant with someone else's work. Rather, I have the impression that the bottleneck is at the PR reviews/merges, but I'm unsure what I could to do help speed up the process there (there is little point in me reviewing my own PRs, and I don't have the write access anyways).

If you know of some place where people coordinate for packaging proof assistants in nixpkgs, I would be interested in it, to avoid redoing work someone else has already done.

The bottom line is: if you have any idea about something I could do to help speeding up this process, I am open to hearing it.

> Also, thanks for indicating that `cadical` and `libuv` were needed ❤️

:)
