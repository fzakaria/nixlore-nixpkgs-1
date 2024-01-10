From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: Make `~/.ssh/authorized_keys` optional in AuthorizedKeysFiles
Date: Wed, 10 Jan 2024 17:46:41 +0000
Message-ID: <279894.c1885333368@nixpkgs.nixlore.dev>
In-Reply-To: <279894@nixpkgs.nixlore.dev>
References: <279894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279894#issuecomment-1885333368
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure we should go down that route by default.

I wasn't sure either, that's why I didn't change the default at first, but I bowed to the maintainer's opinion on that one.
FWIW, the previous default behaviour can be seen as a root cause for issues like #31611
