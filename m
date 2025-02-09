From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim-language-server
Date: Sun, 09 Feb 2025 13:04:15 +0000
Message-ID: <380470.c2646294309@nixpkgs.nixlore.dev>
In-Reply-To: <380470@nixpkgs.nixlore.dev>
References: <380470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380470#issuecomment-2646294309
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given your patch I might be able to work out a way to fix that one. Is there a way for me to kick off builds on Hydra, or is that for devs?

In our ecosystem there is no such concept as "Kicking off builds on Hydra" 🙂 . Just open a PR with your fix, and once it is merged, either use a Nixpkgs fork that collects all of the fixes you need (`vscode-extensions.vadimcn.vscode-lldb`, `vim-language-server` and others if you have encountered), or wait for the PR to reach `nixos-unstable` or whatever branch you are following (Use https://nixpk.gs/pr-tracker.html ).

Feel free to request my review for your fixing PR - it might help it get merged quicker.
