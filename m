From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: include configure.xml (#353169)
Date: Tue, 05 Nov 2024 17:35:32 +0000
Message-ID: <353197.c2457789430@nixpkgs.nixlore.dev>
In-Reply-To: <353197@nixpkgs.nixlore.dev>
References: <353197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353197#issuecomment-2457789430
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm afraid I don't know how to undo that mistake.
> 
> `git rebase -i HEAD~2` and remove the offending commit

Thanks for the explanation!  I've removed the offending commit and force-pushed.  The repository shows the branch as being one commit ahead of NixOS/nixpkgs/master, but this PR hasn't updated, presumably because it is closed (and I can't reopen it).

![2024-11-05_18-29](https://github.com/user-attachments/assets/f5778e65-ce02-436a-a6d1-40a6a385e0c5)

https://github.com/NixOS/nixpkgs/pull/353842 has the same changes.
