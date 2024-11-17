From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of reliable feedback channel for PRs
Date: Sun, 17 Nov 2024 15:00:57 +0000
Message-ID: <356607.c2481307190@nixpkgs.nixlore.dev>
In-Reply-To: <356607@nixpkgs.nixlore.dev>
References: <356607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356607#issuecomment-2481307190
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Use GitHub's facilities to prevent comments by maintainers
> 
> I think this only happens if the PR author blocked you. (Or the PR was locked and closed due to mass ping)

This seems to confirm what I wrote above: The PR author having control over maintainers' ability to comment.

The problem might be that the blocking mechanism serves a different purpose, which might be incompatible with what expected from committers and maintainers. Users usually would block someone with whom they don't want to communicate. This is fine, but it collides with the `nixpkgs` community spirit at least at the point where the user still files PRs that touch packages maintained by those with whom they do not want to communicate with.
