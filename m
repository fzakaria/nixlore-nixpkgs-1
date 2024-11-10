From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate packages to pkgs/by-name, take 1
Date: Sun, 10 Nov 2024 02:55:26 +0000
Message-ID: <354531.c2466559391@nixpkgs.nixlore.dev>
In-Reply-To: <354531@nixpkgs.nixlore.dev>
References: <354531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354531#issuecomment-2466559391
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't consider merge conflict as necessary, it only affects people not knowing how to use git. Once you pick up git as your workflow, you have to learn to deal with merge conflicts.

This may have an impact on some older PRs, but if it is an unnecessary functional improvement, "the contributor is no longer there" is basically the same as "there is a pending issue but no response", and is often not what we want to see. For other more critical/valuable PRs, rebasing PR in case contributor is not responding has long been a common practice among committers (and `gh pr checkout` is also quite handy for this).

I do hope that GitHub can have rebase/fixup tools as web app, so that we will not break signatures and can it be more friendly to people who do not know how to use Git.
