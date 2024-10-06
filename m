From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Graphite
Date: Sun, 06 Oct 2024 15:50:10 +0000
Message-ID: <346762.c2395486090@nixpkgs.nixlore.dev>
In-Reply-To: <346762@nixpkgs.nixlore.dev>
References: <346762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346762#issuecomment-2395486090
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT the `wasm32-unknown-unknown` target is not yet supported by nixpkgs's rust tooling.
Upstream has a `shell.nix` that uses an external overlay for wasm support. You might be able to use that to build the package yourself (not as a derivation).

If there's more interest I can try to create an out-of-tree package definition, using that overlay.
