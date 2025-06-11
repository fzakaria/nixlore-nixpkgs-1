From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: go via the Nix daemon even as `root`
Date: Wed, 11 Jun 2025 18:58:26 +0000
Message-ID: <415701.c2963857848@nixpkgs.nixlore.dev>
In-Reply-To: <415701@nixpkgs.nixlore.dev>
References: <415701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415701#issuecomment-2963857848
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you could create a new socket, without `--stdio`. I'm currently using a custom binary for that, but that should all be possible in the CLI.
