From: "abcsds" <abcsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: cython and pyliblo with liblo throws cython-0.29.37.1 not supported for interpreter python3.13 error
Date: Sun, 22 Jun 2025 09:42:48 +0000
Message-ID: <389149.c2994081003@nixpkgs.nixlore.dev>
In-Reply-To: <389149@nixpkgs.nixlore.dev>
References: <389149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389149#issuecomment-2994081003
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue through adding the package `lmms` and enabling `waydroid` virtualization. I found the dependencies using `nix-tree` on the flake derivation for my non-building NixOS config: `nix run nixpkgs#nix-tree -- /etc/nixos --impure --derivation`. Searched for carla, pyliblo, or cython, and temporarily disabled the dependencies and services that require them. Hope this is useful if anyone needs to rebuild their configs before this issue is closed.
