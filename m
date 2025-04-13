From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Sun, 13 Apr 2025 13:27:17 +0000
Message-ID: <395063.c2799953495@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2799953495
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe i can do all the fixes needed within a ~week.
> 
> Great! Do we need to collect those all in a single PR to avoid intermediate broken states with both libnices, or can any of them be fixed separately? Either way, it sounds like the thing for me to do here is wait a bit until all those fixes are ready?

I'd have preferred something like a merge queue to group all these fixes together. Alas, we don't have that.
There is three ways to go about this, two of those reasonable. The first (unreasonable) approach is to branch out from staging and group all the libsoup related updates on a branch, then merge that to staging in a week. More reasonable is to make one giant PR doing all the updates, but that is likely hard to review. Likely the easiest is to just target staging branch with all PRs related to this, and merge them all at once.
