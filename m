From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Mon, 10 Jun 2024 05:26:37 +0000
Message-ID: <318552.c2157296986@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#issuecomment-2157296986
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pluiedev The official websites points to a different repo (?):

Confusingly there are also two different repos for the_Foundation, one on Gitea and one on Codeberg. At this point I have no idea anymore what's supposed to be the "canonical" Git repo to base on

> Also FYI,  on the GitHub repo, `2.3.1` is a quite old tag (2021), and there are more recent commits that are not part of any release (5 months ago).

We should try to target stable releases if possible. The other commits belong to what the author calls "Doomsday 3", which seems to be still majorly unstable per a blog post I read. Still, we could perhaps package it separately under `doomsday-engine3` or something
