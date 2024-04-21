From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: podman
Date: Sun, 21 Apr 2024 16:19:37 +0000
Message-ID: <305769.c2068123599@nixpkgs.nixlore.dev>
In-Reply-To: <305769@nixpkgs.nixlore.dev>
References: <305769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305769#issuecomment-2068123599
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried on x86_64-darwin and got the same error. However building from master with:
`nix build github:nixos/nixpkgs#podman` builds without error.
