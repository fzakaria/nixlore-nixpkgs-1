From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Remove caadar from maintainers
Date: Sun, 31 Dec 2023 10:54:05 +0000
Message-ID: <277735.c1872919425@nixpkgs.nixlore.dev>
In-Reply-To: <277735@nixpkgs.nixlore.dev>
References: <277735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277735#issuecomment-1872919425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You ignored @piegamesde commment about not moving packages to by-name so it's easier to view the diff.

No, I didn't.

This PR is way easier to read than before, where the blob couldn't be differentiated.
The migrations to by-name were split in dedicated commits, separated from the other ones that rewrite the expressions. 
That reduces the "noise" of delete-and-rewrite.

Further, GitHub allows to view the commits individually.

Further, let's pick the comment of piegamesde:

https://github.com/NixOS/nixpkgs/pull/277446#issuecomment-1872534816

> I think that separating out the commits which move the files into by-name would be a good idea, so that the diff renders cleanly in GitHub.

And I have followed their advice here by splitting the files being moved.
Even if the squashed view provided by default from GitHub interface is not compact, the separated commits can be read cleanly, as said before.
