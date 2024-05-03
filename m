From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.ncurses5
Date: Fri, 03 May 2024 15:10:21 +0000
Message-ID: <308784.c2093214783@nixpkgs.nixlore.dev>
In-Reply-To: <308784@nixpkgs.nixlore.dev>
References: <308784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308784#issuecomment-2093214783
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I never touched `ncurses5` package, but if I had time I would run [git bisect](https://git-scm.com/docs/git-bisect) to find the commit that caused this problem. If you don't have time, I'll do it in the next two weeks.

I might be able to do it next week, not sure though..


Weird thing is, as discussed in #307983, that seemingly building androidenv platformtools sometimes results in that build crash, for some not.. 
I'm not that familiar with nix yet, but thats a rather weird occurance to me, might it be that pkgsi686Linux.ncurses5 was buildable once and @FlafyDev still has it cached in his system?
I currently circumvent this problem by removing pkgsi686Linux.ncurses5 from plotformtools build inputs.

does `nix build nixpkgs#pkgsi686Linux.ncurses5` at least result in the same error for someone else or might it be a problem with my system?
