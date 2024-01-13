From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [jupyter-notebook] regression: command mode keyboard shortcuts broke with jupyterlab-4.0.7
Date: Sat, 13 Jan 2024 14:23:43 +0000
Message-ID: <280539.c1890472270@nixpkgs.nixlore.dev>
In-Reply-To: <280539@nixpkgs.nixlore.dev>
References: <280539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280539#issuecomment-1890472270
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, after a confusing moment, I've realised that at least under some circumstances, the a/b shortcuts do work. `j/k` and `up/down` do appear to work! There was definitely a moment where a/b did not work but I can't seem to reproduce that now :thinking:. I'll update the issue body.

`nix run .#jupyter` on `2b4e2bf1883f` and `39bd27fd2e71dbcf87efdb675500496fa3cd2633` in nixpkgs seems to be enough to reproduce the issue.
