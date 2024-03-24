From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 24 Mar 2024 17:16:23 +0000
Message-ID: <296581.c2016876311@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#issuecomment-2016876311
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be reasonable instead for me or someone else to subdivide this pull request informally and provide a "review checklist" in the initial post (editable by maintainers) that individual reviewers should check pieces off of as they reviewed them

The problem with this approach is that a change is never "done" until it's merged.  People can keep making suggestions throughout the huge PR as long as one thing is not checked off.  It's also extremely difficult to keep track of lots of different conversations on a big PR.

If you need to have an overview of the whole thing, big PR open as a draft showing everything that needed to happen, and so you could verify that put together everything still worked, but actually merge stuff gradually through smaller, reviewable PRs, and then rebase the big PR on top of those every time something is merged.
