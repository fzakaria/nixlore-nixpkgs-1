From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: copy webUI assets to $out/lib
Date: Tue, 30 Dec 2025 12:00:11 +0000
Message-ID: <330463.c3699138113@nixpkgs.nixlore.dev>
In-Reply-To: <330463@nixpkgs.nixlore.dev>
References: <330463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330463#issuecomment-3699138113
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is now effectively stale as the necessary web UI assets can be fetched from the upstream tree-sitter flake.nix: https://github.com/tree-sitter/tree-sitter/blob/98de2bc1a87bd2e7ef7f299fbd8843400978efe4/flake.nix#L140-L143

The current derivation in nixpkgs is setup such that the `wasm` file is never produced, and personally I have just been vendoring the js and wasm files.
