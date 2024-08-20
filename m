From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Tue, 20 Aug 2024 09:26:48 +0000
Message-ID: <335989.c2298398470@nixpkgs.nixlore.dev>
In-Reply-To: <335989@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#issuecomment-2298398470
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this look now?  I would like to add an update script before this is merged, but first wanted to get feedback on the package rewrite.

I also managed to find a note about `mailctl` becoming `oama` in the git history, and added a link to the referenced GitHub Discussions thread with the background, which I have put in the PR description.  The redirect is because it's the same repo, just renamed.  That also means that this tool used to be published on Hackage (it's gone now, but I distinctly recall looking at the dependencies of `mailctl` from its page on Hackage), so it appears the author has moved to publishing via GitHub releases instead.
