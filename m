From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Sun, 21 Jul 2024 20:21:11 +0000
Message-ID: <328972.c2241763284@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-2241763284
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof. Out of curiosity, what happens if you:

1. boot a system with the new kernel parameter
2. wait till you reach the graphical freeze
3. press ctrl and a function key to switch to a different TTY from the graphical one
4. press ctrl and the function key to switch back to the TTY that's doing the graphical stuff

Does that unfreeze it?
