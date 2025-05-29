From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Thu, 29 May 2025 13:10:14 +0000
Message-ID: <412068.c2919347768@nixpkgs.nixlore.dev>
In-Reply-To: <412068@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#issuecomment-2919347768
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the workflow will now post review comments as "Request Changes".
>
> Sometimes we have to modify a commit, for conflict resolution. This is bad, it'll block the PR, as commiters have the permission to "block" the PR by "requesting changes". nixpkgs-ci in the sense is also a commiter.
>
> IMO, review "Comment" should be used instead.

I disagree. Anyone who can merge a PR can also [dismiss](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/dismissing-a-pull-request-review) a "Request changes" review.

This being a manual step encourages the reviewer to actually check whether the review _should_ be dismissed or not.

Example

![Screenshot From 2025-05-29 14-08-38](https://github.com/user-attachments/assets/3874d763-a0d7-4910-bd45-a4a1e0ce1632)
![Screenshot From 2025-05-29 14-08-52](https://github.com/user-attachments/assets/756b2d55-1088-40ba-b304-e1d44733e6de)

The generated review text explicitly mentions that committers should dismiss the review if it is invalid.
