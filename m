From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Mon, 09 Jun 2025 20:27:24 +0000
Message-ID: <415259.c2956944650@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2956944650
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we need to get too hung up on maintaining the exact status quo of an unofficial labeling bot 🙂

Not necessarily, no - but it was the only data point I found, so far, about which behavior to prefer.

> These are related but subtly different; one relates to whether "old" approvals still count, the other relates to "who" can sign off the latest code.

Yeah, I'm not suggesting to require approvals before merge, so the second option doesn't apply. This would be another different discussion.

> I'd be in favour of this PR counting all approvals; outdated or not, and by committers or not. IIUC that is how the PR behaves currently?

Correct.

> I think follow-up PRs/issues could discuss whether we want to add another label for "up-to-date approvals" and/or formalise what exactly counts as an "approval" for the existing label. Whether and what branch protection/rulesets we want should also be a separate discussion.

Fine by me, we'd just make sure that this automation doesn't conflict with other automation approaches, flipping labels back and forth. So those would need to be disabled.
