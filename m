From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 11:42:03 +0000
Message-ID: <403091.c2849167608@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849167608
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that `pocl`'s CPU-detection detected Hydra's CPU, which might have features my CPU doesn't have.

Agreed, pocl use the unwrapped clang Compiler and the binary output might be machine dependent.

running `nix hash path /nix/store/gv3gdfxl1v23f9wvrj0zspfn48apm21k-pocl-6.0-unstable-2025-01-02`
diff 
1. my local build on intel x79 platform : sha256-EPJFSE1FIgAdZRoEgxyKdma3Clpbrd8PMbHD+0nLSgk=
2. cache.nixos.org: sha256-5PE1Xy+I7L3XXfG8zX/vRDrH0NqvuWW7OBuBEq4pbdw=
