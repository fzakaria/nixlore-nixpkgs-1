From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for commit title guidelines adherence
Date: Wed, 17 Jan 2024 15:47:13 +0000
Message-ID: <281573.c1896086126@nixpkgs.nixlore.dev>
In-Reply-To: <281573@nixpkgs.nixlore.dev>
References: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573#issuecomment-1896086126
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of more automation, but only for things that actually make sense and are beneficial. Let's be very specific about what we want to enforce and why.

> Starts with <component>:

What's the reason behind wanting to do this?
- The fact that ofborg needs to [use the commit messages](https://github.com/NixOS/ofborg#automatic-building) to infer what to build is just a hack imo, we could implement something better.
- Related is [conventional commits](https://www.conventionalcommits.org/), but the main purpose of that is automated SemVer tooling, which is not relevant for us.
- I guess this might be mainly for a clean and searchable history, since you can just `grep` for titles to find stuff. That seems like a decent reason to do this. However I also think this is a symptom of poor tooling, e.g. if we had an easy way of looking up which commits changed packages (which btw could be much more informative than just version information), we wouldn't really need this.

> Lower case after :

This seems entirely pointless to me, I can't see a reason to do that.
