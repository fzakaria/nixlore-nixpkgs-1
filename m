From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Mon, 16 Jun 2025 13:11:11 +0000
Message-ID: <295973.c2976600598@nixpkgs.nixlore.dev>
In-Reply-To: <295973@nixpkgs.nixlore.dev>
References: <295973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295973#issuecomment-2976600598
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To repeat, there is no feedback loop if the PR author halts work and no one can push to the branch.

To repeat, this is not about the feedback loop. This is about the fact that this PR has **context**. I came here by:
- Searching issues about `meta.position` and finding the issue referenced.
- Finding the other PR from there. Reading through the discussion it was hinted, that there is a fundamental problem with the approach and I was linked here.
- Here I found details about this problem.

This should be much more visible and not forgotten. Thus I re-opened.

I agree with the problem in the issue (and btw I **disagree** with merging this, because I think it's the wrong approach). But the PR has 3 approvals, so a discussion about this approach seems appropriate. And this discussion **has not been finalized, yet**.

> and I pity the PR author's inbox if they no longer want to engage with nixpkgs in this context.

You can easily disable all notifications for either a PR or the whole repo.
