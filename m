From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add knownVulnerabilities to old libxml2
Date: Tue, 01 Jul 2025 17:29:52 +0000
Message-ID: <421204.c3024933493@nixpkgs.nixlore.dev>
In-Reply-To: <421204@nixpkgs.nixlore.dev>
References: <421204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421204#issuecomment-3024933493
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused ( :confused: ), because "delaying" seems like a pretty weak argument. If quickness to deliver is the most important metric here, this could have been merged yesterday after the first two approvals already.

I gave :-1: because it feels unfair to brush my comment off as bikeshedding. It's clearly not out of scope, because it's about *the change you made*. And it's also not some minor bikeshedding, because you're fixing something that is already more hacky than we'd like (all the libxml2 overrides) with even more duct tape.

Note, that I did **not** "request changes", so I am not blocking anything. I'd be perfectly happy with a comment along the lines of "yeah, you're right, but I'm not up for it, so I'll proceed as-is". It's just the reasoning and the way your comment came across that I am unhappy with.

> Why is it on me to do additional package cleanup work

I'd like to strongly oppose this. *At no time*, I asked for neither additional work, nor package cleanup. I *only* talked about *the change you made*. You repeated the same `knownVulnerabilities` in multiple places, where I said: This can be done better. Better as in "more maintainable". Which *is* key here, because that's how we got here.
