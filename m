From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: carapace
Date: Sun, 21 Apr 2024 02:35:57 +0000
Message-ID: <305607.c2067867188@nixpkgs.nixlore.dev>
In-Reply-To: <305607@nixpkgs.nixlore.dev>
References: <305607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305607#issuecomment-2067867188
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure the issue is with carapace, could you run `nix build github:nixos/nixpkgs/nixos-unstable#carapace` and confirm? Alternatively if you are running nixpkgs-unstable, run `nix build github:nixos/nixpkgs/nixpkgs-unstable#carapace`.
