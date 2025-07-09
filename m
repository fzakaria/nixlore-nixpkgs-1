From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: /usr/bin/xdg-open: No such file or directory
Date: Wed, 09 Jul 2025 20:15:52 +0000
Message-ID: <423871.c3053877852@nixpkgs.nixlore.dev>
In-Reply-To: <423871@nixpkgs.nixlore.dev>
References: <423871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423871#issuecomment-3053877852
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too have this issue. Additionally the message `sh: line 1: xdg-user-dir: command not found` is printed multiple times. This however doesn't seem to have any adverse effects. Launching `steam` inside a `nix shell nixpkgs#xdg-user-dirs` seems to quell this error. No such luck with the seemingly hard-coded `/usr/bin/xdg-open` though.
