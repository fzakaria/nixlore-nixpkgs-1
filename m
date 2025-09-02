From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Tue, 02 Sep 2025 15:10:39 +0000
Message-ID: <425040.c3245758860@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3245758860
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a next step, I suggest we look at issues with the following criteria:
- "packaging request" label
- no "scope tracking" label
- 0 or 1 comments only

That's another [439 issues](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20state%3Aopen%20label%3A%220.kind%3A%20packaging%20request%22%20-label%3A%225.scope%3A%20tracking%22%20comments%3A%3C2). I looked through ~80 of them, the big majority of comments are:
- Code examples, which would be a great starting point for our suggestion to open a PR instead,
- soft rejections due to some criteria that likely exclude this from going into Nixpkgs,
- the old stale bot commenting when marking it stale.

None of these have an ongoing discussion, I think we can easily close all of these without losing anything. In fact, we'll probably get a few new PRs, because some will put up these code examples as PRs.

Will add the label to all of them.

Edit: Done. We now have 592 package requests left.
