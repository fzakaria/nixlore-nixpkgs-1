From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 00:18:17 +0000
Message-ID: <379731.r2884789578@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#pullrequestreview-2884789578
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if you're calling out my reviews or prior ones. But thanks for drawing greater attention to https://github.com/NixOS/nixpkgs/issues/387072 and linking the antipatterns article; I'm a big fan of that issue, especially when reviews get too opinionated or start falling into any of the antipatterns you also linked :tada: 

> a lot of this review has been on very small stylistic changes. The point of a formatter is to _prevent_ reviews on stuff like whitespace.

In this case, there was an accidental auto-format using the wrong tool, creating formatting changes entirely unrelated to the PR. So it was correct to mention them.

While I agree we should avoid nit-picking on style, that doesn't mean we shouldn't question whether seemingly unrelated changes should be part of the PR. Even if those unrelated changes happen to be stylistic.

> the requested changes are increasingly becoming minor nitpicks

I'll admit to posting a couple nits, however they were clearly framed as suggestions and/or questions, not requests for changes. IMO the difference is important.

> just don't think 82 comments should be the norm on every single nixpkgs PR

100% agreed. I think most of those were part of this thread debating whether variables should be in init scripts or set by systemd: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1944583438

But frankly I'm not sure how this PR has managed to drag out for 4 months(!) I guess the GNOME release and 25.05 release didn't help, but still. I'm sure the author would appreciate some definitive feedback from the GNOME team :slightly_smiling_face: 

> Much of this review has also been done in multiple stages, which unnecessarily draws out the process for the contributor.

The last few reviews were done in stages because they related to newly pushed changes. However, I can't speak for the reviews before that.

---

I hope I don't sound combative or defensive; I just want to avoid going too far in the other direction; where having non-blocking discussions, commenting on things accidentally missed in earlier reviews, or commenting on newly pushed changes becomes demonized. There's definitely a middle ground here.
