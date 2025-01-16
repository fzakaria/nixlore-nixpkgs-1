From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] trilium-next-{desktop,server}: init at 0.90.12
Date: Thu, 16 Jan 2025 19:04:53 +0000
Message-ID: <374087.c2596553880@nixpkgs.nixlore.dev>
In-Reply-To: <374087@nixpkgs.nixlore.dev>
References: <374087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374087#issuecomment-2596553880
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash-mismatch for darwin:
```
error: build of '/nix/store/j0vdh3r9pbyfh4cwl8f5wrwbfr3f2l3z-source.drv' on 'ssh://nix-darwin' failed: hash mismatch in fixed-output derivation '/nix/store/j0vdh3r9pbyfh4cwl8f5wrwbfr3f2l3z-source.drv':
         specified: sha256-mpq5eUmKusckCU4c5RexCp/pjjc2RjOk8/eZ2c4EaEs=
            got:    sha256-m5OYS/ezVdDATuxiHZiIgmjc7eMaGQrNvriimgT1luQ=
```
