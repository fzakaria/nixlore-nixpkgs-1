From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.4.0 -> 2.5.0
Date: Tue, 04 Mar 2025 15:39:37 +0000
Message-ID: <384742.r2658043571@nixpkgs.nixlore.dev>
In-Reply-To: <384742@nixpkgs.nixlore.dev>
References: <384742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384742#pullrequestreview-2658043571
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't run `nixpkgs-review`, but I can build this derivation using nixpkgs 24.11.
```console
⋋ nixos-version
24.11.20250219.36864ed (Vicuna)

zevisert in /code/
⋋ nix repl
Nix 2.24.12
Type :? for help.
nix-repl> pkgs = import <nixpkgs> {}

nix-repl> d = pkgs.callPackage (builtins.fetchurl { url = "https://raw.githubusercontent.com/NixOS/nixpkgs/63a9133ad651f01c37c797b0a89090fe07f4c318/pkgs/by-name/fl/fluxcd/package.nix"; }) {}

nix-repl> :b d

This derivation produced the following outputs:
  out -> /nix/store/d0d7ngy3piwnhhi34j5vx60wnzv6dhdg-fluxcd-2.5.0
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
