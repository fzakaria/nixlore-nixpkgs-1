From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Sat, 18 Jan 2025 11:26:54 +0000
Message-ID: <374613.c2599678967@nixpkgs.nixlore.dev>
In-Reply-To: <374613@nixpkgs.nixlore.dev>
References: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613#issuecomment-2599678967
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the same issue would happen if the shell was fish or zsh, so the following files also need to be guarded:
- https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/programs/foot/config.fish
- https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/programs/foot/zshrc
