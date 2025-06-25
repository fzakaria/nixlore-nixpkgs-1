From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Wed, 25 Jun 2025 19:07:07 +0000
Message-ID: <371069.c3005852027@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-3005852027
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the reason why I am unsure about how those labels should work exactly is: I don't have a clear picture in mind of *how the labels are supposed to be used*. We need some kind of user story for those labels, imho.

I can imagine how to use "needs reviewer". I filter for those, because they don't have attention. Then I can think about good reviewers that I know and request their review (or even request my own review, but not necessarily).

I can imagine how to use "needs committer". I would combine it with the approvals label to search for PRs which might be ready to commit, but don't have anyone doing so. I can't imagine it being useful *without approvals*.

I have a hard time using "needs review". Like.. there must be reviewers assigned already, right? So *I* as somebody, who is *not* requested for review, can't really benefit from this label. And when I am already requested for review.. then I should be aware through other means, theoretically.

I can only imagine using "needs changes" in a negative filter. Similar with `-is:draft -label:merge-conflict` etc. to get a list of PRs that might be suitable for merge. I can't imagine using "needs changes" in a positive filter at all.
