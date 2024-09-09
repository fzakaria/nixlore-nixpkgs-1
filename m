From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mesonEmulatorHook:_don=E2=80=99t_use_`lib.escap?= =?utf-8?q?eShellArg`?=
Date: Mon, 09 Sep 2024 16:35:04 +0000
Message-ID: <336890.c2338575170@nixpkgs.nixlore.dev>
In-Reply-To: <336890@nixpkgs.nixlore.dev>
References: <336890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336890#issuecomment-2338575170
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, we already switched to the pull request title option after this discussion :) Which is better (IMO), but it does make merges a little harder to spot.

Nice! Its not too bad imo since they are always merge commits so can be seen/filtered okish.

> PR description would not be so good because our PR description template has a lot of HTML/Markdown cruft in it and PR descriptions aren’t really reliably updated for changes as the PRs evolve.

Yep that is a struggle indeed, its a balance. The template has too much info that is better off verified by CI. Having the comments not be comments and have a "DELETE ME" string in them can also serve a bit like the Van Halen brown-m&ms test, we can see at a glance who did not read the PR template body :).
