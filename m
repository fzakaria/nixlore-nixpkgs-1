From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: after 24.11 update, `rust-analyzer`, `arrterian.nix-env-selector`, and `vscode` no longer work together
Date: Wed, 05 Feb 2025 15:25:57 +0000
Message-ID: <373450.c2637239464@nixpkgs.nixlore.dev>
In-Reply-To: <373450@nixpkgs.nixlore.dev>
References: <373450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373450#issuecomment-2637239464
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretty sure this is `nix-env-selector`'s fault — i think it's using old `nix-shell`s rather than creating new ones
