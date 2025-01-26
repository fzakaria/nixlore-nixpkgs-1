From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sun, 26 Jan 2025 15:40:12 +0000
Message-ID: <376800.c2614473617@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2614473617
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rather than rebasing, consider splitting the changes to
> 
> 1. `pkgs/development/python-modules/psycopg/default.nix`
> 
> 2. `pkgs/development/python-modules/pypass/default.nix`
> 
> 3. `pkgs/servers/sql/postgresql/generic.nix`
> 
> 
> ... out into their own PRs.

Right. Took them out here, will open a new PR for those.
