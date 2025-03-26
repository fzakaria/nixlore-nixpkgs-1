From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 26 Mar 2025 21:07:35 +0000
Message-ID: <387072.c2755750247@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2755750247
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drupol is a great reviewer and contributor in my opinion, please note that commiters are still human and can make mistakes.

I agree there are some styling guidelines that some commiters really care about, while others are very lax. The reason "we care lot of about styling" is because we want to have a maintainable codebase, using deprecated/buggy coding styles can produce bugs in the long run (like in the case of `rec` vs `finalAttrs`).

I absolutely agree that such style guides are better be documented. It will help new users as well as reviewers.

As for arguing for weeks, that is unfortunately normal for a big project like Nixpkgs. We commiters get a lot of review requests and we ourselves go through the PR lists (6.5k and counting). So some can get buried, my suggestion to new contributors would be to ping a commiter again, to draw attention to their PRs, of course in moderation and non spammy way.

If you are a reviewer or nixpkgs maintainer without commit access, please consider pinging a commiter that you know/have interacted with, if you think the PR is ready to be merged.

On another note: To be fair, "request changes" review option from a commiter, blocks "merge" with a large warning, so it can indeed drive away new contributors. My own preference is to use the default `review` option, unless we have reasons to block the PR.

And since a lot of PRs, are just blocked on these minor non-blocking styling nitpicks, my own personal preference is to just push the **minor nitpicks** to the contributor branch ourselves (github allows us to), and leave a note...why I have done that. Then merge. Some people may argue that we are "invading" our contributor's space, I think it's better to do it ourselves if we got time, than to have the legit PR sitting for weeks.
