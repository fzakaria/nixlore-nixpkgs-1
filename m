From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Wed, 25 Jun 2025 16:20:20 +0000
Message-ID: <371069.c3005384511@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-3005384511
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Leverage GitHub Actions or an App to add the following labels to PRs:

Once #419878 is merged, we have a good base to start adding new labels in the new labels.yml workflow. We manage merge-conflict, stale, approvals and rebuilds already.

> I am not sure GHA can respond to all the relevant events. Probably the easiest solution would be to use the API directly with a bot account.

That's what we do now - every PR is looked at roughly once a day. And within 10 minutes, if anything in that PR changed. So that should work well here, too.


> `4.stage: awaiting reviewers`, for when a PR has no reviewers after `nix-owners` runs.
> `4.stage: awaiting review`, for when a PR has review requests, but no published reviews yet.
> `4.stage: awaiting changes`, for when there is any published review with unresolved comments.

Those sound like they are a doable.
