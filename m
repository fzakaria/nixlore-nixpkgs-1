From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: manage "needs: reviewer" label
Date: Fri, 04 Jul 2025 12:23:59 +0000
Message-ID: <422069.c3036020400@nixpkgs.nixlore.dev>
In-Reply-To: <422069@nixpkgs.nixlore.dev>
References: <422069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422069#issuecomment-3036020400
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this in my fork, fixed a small issue and added the label to Nixpkgs. Will merge after CI is through.

This label in itself should be uncontroversial, because it enables something that is not possible via GitHub's native search functionality: Searching for PRs without reviewers. (Interestingly, searching for PRs "without assignee" *is* possible with `no:assignee`, but I didn't find anything for reviewers).

It remains to be seen how useful this label will be... but we can only tell after this has gone through all PRs once and added all the labels. Will be interesting to see how *many* of those labels we will end up with.
