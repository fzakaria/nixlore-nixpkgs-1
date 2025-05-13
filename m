From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Tue, 13 May 2025 05:37:36 +0000
Message-ID: <402320.c2875104039@nixpkgs.nixlore.dev>
In-Reply-To: <402320@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#issuecomment-2875104039
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels like bikeshedding. Sure, they're not directly relevant, but reverting the changes would be wasting time and it would take even more time and reviewer/maintainer bandwidth to make the changes in another PR. Practically speaking, they're fine to stay in IMO. We are trying to maintain a complex and heavily used package ecosystem here, not be the perfect software development model. Just my two cents. Feel free to ignore.  

You're right that, technically, we should avoid mixing concerns in a single commit or PR.

In this case, my PR does mix a few distinct changes:

1. Switching to gitSetupHook
2. Switching to finalAttrs
3. Minor clean-up (e.g. removing "with lib;")

If I were reviewing this PR myself, I wouldn't have requested changes either, mainly because I know how limited our time and resources are, and I appreciate it when someone takes care of these improvements, even when bundled (In fact, I often take the same approach when reviewing, but I rarely ask for such commits to be split.).

However, the context here is slightly different. Self-merging isn't an option, and I'm still learning the ins and outs of hook usage. That’s why I’d rather have it reviewed thoroughly, even if it means splitting it.

No worries at all about the request, I'm not offended or frustrated. I know some contributors might have closed the PR in response to such feedback, but that’s not how I approach collaboration.
