From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux: versions later than 3.4 break default shell behaviour on darwin
Date: Sun, 13 Oct 2024 17:20:29 +0000
Message-ID: <348103.c2409057378@nixpkgs.nixlore.dev>
In-Reply-To: <348103@nixpkgs.nixlore.dev>
References: <348103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348103#issuecomment-2409057378
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to upstream tmux (https://github.com/tmux/tmux/issues/4162) this appears to be a bug in `tmux-sensible` which is being implemented in my case by the `home-manager` `programs.tmux` directives.

"Note that a fix in 3.5 and 3.5a to correctly set SHELL for run-shell and if-shell reveals a bug in the tmux-sensible script, causing it to set default-shell to /bin/sh. This can be worked around by adding this to .tmux.conf after the tmux-sensible script is invoked:"

There is already a bug report in with home-manager: https://github.com/nix-community/home-manager/issues/5952

Probably possible to close this one now, and wait for the HM fix.
