From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Wed, 26 Jun 2024 10:57:30 +0000
Message-ID: <288931.c2191410268@nixpkgs.nixlore.dev>
In-Reply-To: <288931@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#issuecomment-2191410268
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suggest you to forward it for review by darwin maintainers.
> 
> How do you suggest I do this?

There isn't a perfect recipe.

To find reviewers:

1) There is a darwin channel at Matrix. You can ask for reviews there.

2) Seek people in nixpkgs that have merged/builds darwin PRs.

3) Find contributors using "git history" (At GitHub interface is easy) at darwin packages.

4) Remember active contributors for each ecosystem. Forward requests to those people.

How to proceed:

Add one person at a time with interval (1/day is good) until your issue is sorted.
If you were to ping too many people at once, you'd warn people unnecessarily. Since a single person is enough to handle your issue.
As we don't know who is available, we just keep adding people until someone answers.
As you are not a contributor yet you can't add 'users' for review yet. But you can message tagging. Like:

> @username Review, please?

I'll ask wegank to review this PR since I know he is a darwin user and very active.
We should never forward the same person too many PRs, or else they get annoyed/bogged down.
Once I forwarded 200 PRs to SuperSandro2000. Poor Sandro. S2

TL-DR: Use your good sense.
