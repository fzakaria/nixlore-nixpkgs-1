From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 4.1.0 -> 5.0.0
Date: Sat, 12 Dec 2026 17:34:29 +0000
Message-ID: <600589.r6314393054@nixpkgs.nixlore.dev>
In-Reply-To: <600589@nixpkgs.nixlore.dev>
References: <600589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600589#pullrequestreview-6314393054
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Source hash matches `nix hash path` of the upstream git tag 5.0.0
- [x] cargoHash correct: the vendor fetch and build worked
- [x] `nixpkgs-review rev HEAD` on x86_64-linux: 4 packages built (alejandra, vscode-extensions.kamadorueda.alejandra, python313Packages.mdformat-nix-alejandra, python314Packages.mdformat-nix-alejandra)

Not tested: aarch64-linux, darwin.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
