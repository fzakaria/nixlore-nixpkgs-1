From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Mon, 06 Jan 2025 18:30:42 +0000
Message-ID: <353386.c2573678605@nixpkgs.nixlore.dev>
In-Reply-To: <353386@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#issuecomment-2573678605
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, no mass ping this time :sweat_smile:, but somehow I still included one commit which isn't mine. Sorry about that! To be honest I've never used the git rebase command before contributing here so there are still some misunderstandings. I guess this happened because at some point I did a `rebase -i` on the commit before the one that my branch was based on.

I checked `git diff upstream/master` before pushing and only my changes were visible, how come this other commit shows up in the PR anyway?

EDIT, note to self:
Okay, I fixed it with `git rebase upstream/master` and learned you can preview which commits will show up in the PR using `git log upstream/master..(your branch)`
