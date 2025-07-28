From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Mon, 28 Jul 2025 22:30:47 +0000
Message-ID: <360897.c3130042553@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-3130042553
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where the best place to ask this is. Asked it in the PR as well, later saw that one is already closed.

I got unexpectedly hit by this today on nixos unstable on rebuilding the config (no flakes, no home manager):
`error: Package ‘libsoup-2.74.3’ in /nix/store/n8dygvqyyysa9ymvz4fc08d0l3ks7nk6-nixos/nixos/pkgs/development/libraries/libsoup/default.nix:134 is marked as insecure, refusing to evaluate.`

I don't include any of the above mentioned packages directly, so I guess its a dependency of something. Is there an easy way to find out which of my included packages depends on it?
