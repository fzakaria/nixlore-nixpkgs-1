From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Thu, 26 Jun 2025 07:34:43 +0000
Message-ID: <371069.c3007492644@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-3007492644
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was recently impressed by the gitea label bot in [go-gitea/gitea#34857](https://github.com/go-gitea/gitea/pull/34857). It manages merging requirements not review state.

I can imagine that labels representing the state of GHA and OfBorg could help big time to filter for mergeable PRs. To avoid too much labeling activity, maybe a single label that is set once OfBorg is done and both GHA and OfBorg are all green? Or maybe even just a label to represent that OfBorg is still running / already done?

> `4.review: needs reviewers`
> `4.review: needs committer`

Would it make sense to put those into `9.needs` instead? They really indicate a lack of certain resources on the PR.
