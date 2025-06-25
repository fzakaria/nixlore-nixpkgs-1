From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removal of outdated / unused labels
Date: Wed, 25 Jun 2025 16:53:27 +0000
Message-ID: <419944.c3005477444@nixpkgs.nixlore.dev>
In-Reply-To: <419944@nixpkgs.nixlore.dev>
References: <419944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419944#issuecomment-3005477444
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These all seem reasonable to remove.

> `merge-queue`

I think this may have been from when Mergify was briefly in use. Mergify users often use a label to enqueue PRs.

> `2.status: work-in-progress` - this one is actually used a bit, but I don't understand why: This is what GitHub's "draft" feature is for!

For this one specifically, should we mark all labelled PRs as draft before deleting the label?

Maybe some people are using it on issues, to indicate someone is working on them? This is probably better represented by GitHub's references.
