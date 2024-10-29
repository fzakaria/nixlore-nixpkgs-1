From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Tue, 29 Oct 2024 19:48:21 +0000
Message-ID: <351919.c2445192187@nixpkgs.nixlore.dev>
In-Reply-To: <351919@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#issuecomment-2445192187
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we going to want to get this in before ZHF and before the merge?

I missed this comment. Yes, I think so, assuming we agree that it seems like a good idea to merge, although if it happens with the `staging-next` merge then it can also just target `master` since it makes no difference in terms of additional jobs.
