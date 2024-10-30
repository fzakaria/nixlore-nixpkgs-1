From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Wed, 30 Oct 2024 05:01:36 +0000
Message-ID: <351919.c2445856006@nixpkgs.nixlore.dev>
In-Reply-To: <351919@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#issuecomment-2445856006
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I guess it could be merged now and another `staging-next` eval kicked off. Or it could be merged directly before the merge into `master`. I don’t know really; I don’t understand Hydra bottlenecks well enough to say what’s best and it was enough of a pain to figure out what was going on here and come up with a safe‐seeming plan to address it, so I’ll let someone else do the scary merge.
