From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 13 Mar 2024 12:42:34 +0000
Message-ID: <286822.c1994308975@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1994308975
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to summarize the status of your comment: unfair
>    possible incorrect usage of echo -e

I think it's ok. I've reworked the display a bit to make compareason between strings easier on the eye with a clearer description of what each value is. It's cheap to change anyway.

>    copy-pasting my code without understanding it

Please be kind.  Assume good faith rather than strawmen. This was a draft and that bit of code was reverted because its author didn't understand it either so it didn't matter to me.

This should be ready. Neovim builds at least.
