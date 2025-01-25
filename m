From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sat, 25 Jan 2025 21:32:17 +0000
Message-ID: <376800.c2614106489@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2614106489
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will probably only rebase, when the first review is through and the approach is approved in principle.

I approve it in principle, and I hope along the way to learn more about how to use ast-grep to do this job. 🙂 

Rather than rebasing, consider splitting the changes to 

1. `pkgs/development/python-modules/psycopg/default.nix`
2. `pkgs/development/python-modules/pypass/default.nix`
3. `pkgs/servers/sql/postgresql/generic.nix`

... out into their own PRs. The postgres ones I think you're the conflicting agent, and pypass looks trivially mergable.
