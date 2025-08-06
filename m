From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Wed, 06 Aug 2025 19:20:19 +0000
Message-ID: <424345.c3161313601@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3161313601
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer the current state of affairs due to the amount of notifications received. I suppose we could turn off the owners / etc sort of things in the hypothetical PRs, but the additional complexity that would add doesn't seem worth it to me.

Also note that we need to do this PR-based approach if we want to support merge queues for staging-next / staging etc. without bypassers. As long as every committer is still a bypasser, it would also work without requiring PRs for the occasional merge with conflicts.

> Doing manual fixups for occasional https://github.com/NixOS/nixpkgs/labels/1.severity:%20significant PRs, given their merge rate, seems an OK tradeoff for avoiding this notification spew.

I'm not sure I can follow - what do fixups for significant PRs have to do with this?

(I wasn't sure I understood the notification issue in the first place either)
