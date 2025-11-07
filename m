From: "eposse" <eposse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix help links mangled
Date: Fri, 07 Nov 2025 23:19:59 +0000
Message-ID: <355548.c3505348215@nixpkgs.nixlore.dev>
In-Reply-To: <355548@nixpkgs.nixlore.dev>
References: <355548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355548#issuecomment-3505348215
X-GitHub-Login: eposse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same issue with nix 2.32.2 (Determinate Nix 3.12.2), but strangely, while running `nix help | grep "show help"` produces the expected output, doing just `nix help` still shows things like `8;;./nix3-help.mdnix help8;; - show help about nix or a particular subcommand`. I tried it in both the GNOME Terminal and Warp. I'm on Ubuntu 20.04. I have set `TERM=xterm-256color`, but also tried `TERM=xterm-color` with the same result. Any ideas?
