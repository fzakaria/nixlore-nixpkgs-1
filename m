From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot needs to market itself somehow
Date: Fri, 22 Aug 2025 20:07:06 +0000
Message-ID: <378214.c3215487858@nixpkgs.nixlore.dev>
In-Reply-To: <378214@nixpkgs.nixlore.dev>
References: <378214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378214#issuecomment-3215487858
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On approved PRs after some time period has passed (2 days? 1 week?) 

I think that's a fair compromise for notification vs. spam.

It should probably be more like a week - when I had manually reminded maintainers they could merge, their response was "I know, but I'd like to give my co-maintainers time to review as well". Since in general one should wait for ~1 week for maintainer feedback, this should only be posted then.

> `@NixOS/nixpkgs-merge-bot` will comment

The original issue was created in the nixpkgs-merge-bot repo, but was redirected here. I agree with that in principle, because managing something like this is indeed much easier in GHA than by that external tool.

The only thing that I find "hard" from the GHA perspective: Keep up with the capabilities of the merge bot, to know *when* to actually comment. It's pointless if this is out of sync.

It would be great if there was a CLI-way to call the merge-bot for a specific PR *from within GHA* to get the same kind of feedback about it as the actual bot would when it's running.
