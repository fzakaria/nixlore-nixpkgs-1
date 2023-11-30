From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `environment.binsh` does no sanity checking
Date: Thu, 30 Nov 2023 17:02:43 +0000
Message-ID: <270978.c1834174147@nixpkgs.nixlore.dev>
In-Reply-To: <270978@nixpkgs.nixlore.dev>
References: <270978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270978#issuecomment-1834174147
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know. And it should not have been listed on the wiki, either.

But, arguing the other way, a malfunctioning `/bin/sh` is also one of the relatively few things that can strand you by preventing a nixos-rebuild, so a simple sanity check that should never get in the way of legitimate use like `if [ -f /bin/.sh.tmp ] && [ -x /bin/.sh.tmp ]` before installing the new one doesn't seem like it would be overkill to me.

Anyway, I can see the argument either way, I just wanted to bring it up.
