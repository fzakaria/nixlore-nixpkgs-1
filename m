From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Mon, 08 Jul 2024 17:49:16 +0000
Message-ID: <309025.c2214820586@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2214820586
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > apparently, the darwin builders' configuration pull in the OpenSSH NixOS module, but their configuration is also not supposed to depend on stateVersion (and a check enforces that)
> 
> Maybe this is something to be sorted out with the infra team? stateVersion is there for disruptive changes like this and this seems solvable to me.

As I said before, I'd also prefer that solution, I've just not been able yet to dig into the whole darwin builder issue.  I guess I could open a new issue about that, though.
