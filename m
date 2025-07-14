From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 14 Jul 2025 16:25:00 +0000
Message-ID: <425040.c3070198263@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3070198263
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some examples from other distros: https://www.debian.org/devel/wnpp/ https://docs.fedoraproject.org/en-US/epel/epel-package-request/
>

Debian has 3466 outstanding requests, some going back over 20 years.

Fedora is a bit harder to tell, since porting to EPEL != new package, but that component has 2205 bugs and Fedora itself 16k+, but a quick look didn't show me a way to filter on new package requests. And people are paid to work on Fedora things!

I don't look at these numbers and think they're doing the right thing. I think they'd be better off not having these requests, just like I think we are better off not accepting them. 

We don't need to track packages we're missing, as you can easily deduce a missing package. We shouldn't care about what is a popular missing package, because if it's not popular enough for a maintainer to add then that's the metric that should matter.

If we want a place for people to make a wishlist, then put it in a long running discourse thread. If we want clarity in the issue template regarding these requests, I would then explicitly tell users to post in that thread and not create an issue.
