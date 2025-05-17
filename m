From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: arduino-ide crashes with segfault/libxkbfile
Date: Sat, 17 May 2025 15:28:51 +0000
Message-ID: <407966.c2888458627@nixpkgs.nixlore.dev>
In-Reply-To: <407966@nixpkgs.nixlore.dev>
References: <407966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407966#issuecomment-2888458627
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can you test the version from nixos-unstable? It has been update to 2.3.6.

Simply run `nix run --extra-experimental-features "nix-command flakes" github:NixOS/nixpkgs/nixos-unstable#arduino-ide`.
