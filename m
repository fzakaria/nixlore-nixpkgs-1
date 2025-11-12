From: "matt2718" <matt2718@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix help links mangled
Date: Wed, 12 Nov 2025 16:52:03 +0000
Message-ID: <355548.c3522919375@nixpkgs.nixlore.dev>
In-Reply-To: <355548@nixpkgs.nixlore.dev>
References: <355548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355548#issuecomment-3522919375
X-GitHub-Login: matt2718
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this issue with nix 2.32.3 on a cluster running SUSE Linux Enterprise 15. But on my laptop, running Arch, it works fine. I'm using a single-user install from the same tarball on both systems (I'm using a chroot-ed /nix on the cluster, but on the laptop, reinstalling nix this way makes no difference).

The error persists in alacritty, xterm, gnome-terminal, and urxvt, as well as both bash and zsh.
