From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Tue, 14 Oct 2025 12:48:56 +0000
Message-ID: <394870.c3401646134@nixpkgs.nixlore.dev>
In-Reply-To: <394870@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#issuecomment-3401646134
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the treesitter feature could be submitted separately to treesitter maintainers. Unless upstream enables wasm by default, there is no reason for us to do so. I wouldn't mind enabling wasm by default on https://github.com/nix-community/neovim-nightly-overlay/ though (if other maintainers agree).
