From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Thu, 03 Jul 2025 17:56:05 +0000
Message-ID: <420575.c3033096587@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-3033096587
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a general note on `make-derivation.nix`, if you would, please add the functions you need to use from `lib` to the `inherit` block at the top: https://github.com/Princemachiavelli/nixpkgs/blob/cc8d8ff109309bf7946b07808ff3d675fe19af4d/pkgs/stdenv/generic/make-derivation.nix#L6.
