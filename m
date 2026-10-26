From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 14:18:06 +0000
Message-ID: <363992.c6418293084@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-6418293084
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zen-browser saga has been ongoing for 2 years with 5 different init PRs now, and so far not a single one has cleared the commit bit requirement and security concerns. This will not be merged, until not at least one committer stepped up and vouches for this. Until then, reviews are mostly performative in my opinion, gets hopes high where there are none, and wastes everyone's time.

Note that despite all of that you are still free to continue to review this and send suggestions. It's just that in my opinion, keeping this PR a draft should help to align the expectations with reality.

But with all due respect, I believe you are underestimating the time it takes to properly maintain this, especially with the recent changes to Firefox's release cycle. And finding more maintainers to team up does not magically solve this, as in nixpkgs this tends to just result in a lot of duplicate work and diffusion of responsibility.
