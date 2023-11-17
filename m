From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator-rs: init at 0.7.6
Date: Fri, 17 Nov 2023 20:44:12 +0000
Message-ID: <267371.c1817082380@nixpkgs.nixlore.dev>
In-Reply-To: <267371@nixpkgs.nixlore.dev>
References: <267371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267371#issuecomment-1817082380
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for the review, @matthiasbeyer. I've opened two PRs against upstream for the issues I ran into while packaging, and the Nixpkgs commit now no longer holds a patch.

> There are a few things that IMO have to be changed: First of all, the patch file introduces more changes than necessary. Keep the changed stuff from patches as minimal as possible. For example, removing the "RS" prefix - that's renaming the application from what the original authors wanted it to be named. We shouldn't do that.

Removed all branding changes. That can stay in my personal NixOS configuration.

> Also, we might want to see whether we can contribute these changes upstream - what do you think? The changes to the `Makefile` could be contributed upstream I guess... maybe they'll be accepted?

Hope so!

> From the nix code itself, this PR looks fine IMO! 🎉 Thanks again for taking the time for contributing!

Thanks for the review, and I think it's ready for a re-review.
