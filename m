From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 03 Apr 2024 18:00:09 +0000
Message-ID: <293838.c2035256909@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035256909
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since there is no way to catch an abort

Aborts can be catched **outside** Nix.

> would require 1000s of PRs to make the field useful

treewide + shell scripts, like the by-name migration

> makes it much more work if anyone wants to change the logic in the future

the current logic is already complicated and based on leaps of faith.

> maybe it would be better to instruct package maintainers to simply make their src eval on all platforms

violating a series of suppositions like "don' try to build this outside that platform"? Nah.
