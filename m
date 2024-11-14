From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Update grammars
Date: Thu, 14 Nov 2024 09:55:48 +0000
Message-ID: <355501.c2475894125@nixpkgs.nixlore.dev>
In-Reply-To: <355501@nixpkgs.nixlore.dev>
References: <355501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355501#issuecomment-2475894125
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error after this:
```
       ...
       > < version = "0.24.3"
       > ---
       > > version = "0.24.4"
       >
       > ERROR: cargoHash or cargoSha256 is out of date
       >
       > Cargo.lock is not the same in /build/tree-sitter-bundled-vendor.tar.gz
       >
       > To fix the issue:
       > 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the cargoHash field
       >    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
       >
       For full logs, run 'nix log /nix/store/l5f88b1gqbk60p9g2ah7wgd5bklhnfgc-tree-sitter-bundled.drv'.
```
Edit: ops, not yet on staging; but master currently has the error above
