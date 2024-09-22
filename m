From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix path used by run0
Date: Sun, 22 Sep 2024 18:22:00 +0000
Message-ID: <343556.c2366902920@nixpkgs.nixlore.dev>
In-Reply-To: <343556@nixpkgs.nixlore.dev>
References: <343556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343556#issuecomment-2366902920
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh, people have custom flavours of git, git credential helpers, smudge filters, ssh with and without kerberos support, ... It's probably gonna break someones' usecase by changing it. It'd probably be nicer if Nix wouldn't need to shell out to git and use libgit instead, but that's the current state of things, so 🤷

My suggestion would be to have the derivation take a git package as an argument (or none at all). That way someone could either leave the current behavior or pass their git of choice. This feels more like a heuristic than a solution though.
