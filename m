From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Wed, 30 Apr 2025 01:15:41 +0000
Message-ID: <402079.c2840573678@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2840573678
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can a package with failing tests reach the stable nixpkgs channel? Honest question, I'm relatively new to nix and I always thought that this sort of issue could only happen in the unstable channel. My workaround was `nix-channel --rollback` to go back to my last working version of the (stable) channel.

@xavicampa The short answer is that the NixOS project lacks sufficient resources to exhaustively test every package on all combinations of `$platform` × `$architecture`. Testing on Darwin is best-effort, and in this case the Darwin-only build failure just happened to slip through.
