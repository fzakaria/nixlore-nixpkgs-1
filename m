From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Thu, 19 Jun 2025 08:47:15 +0000
Message-ID: <416459.c2987251839@nixpkgs.nixlore.dev>
In-Reply-To: <416459@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#issuecomment-2987251839
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the GitHub ci is just the forefront to hydra, I don't think we need to be overly stingy with this privilege.

Ah gotcha. That makes sense.

We could allow any committer to bypass, which would match the status quo while making the act of ignoring CI much more explicit.

Alternatively, the committer delegation team could grant a "bypass bit" separately. But as you say, this could be granted to a significant portion of committers, perhaps even anyone who's been a committer longer than X weeks?

Assuming it isn't easy to accidentally bypass, then I'm fine with either approach. If bypassing accidentally was easy, it'd kinda defeat the point of having a ruleset in the first place; that's why I was initially assuming most committers wouldn't have bypass bit.
