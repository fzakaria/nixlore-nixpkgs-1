From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd leaks file descriptors
Date: Wed, 13 Nov 2024 15:38:33 +0000
Message-ID: <355205.c2473977301@nixpkgs.nixlore.dev>
In-Reply-To: <355205@nixpkgs.nixlore.dev>
References: <355205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355205#issuecomment-2473977301
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't ship any patches targeting bpf either. Hence me aksing if you have any clue why this is only popping up for us

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L218
