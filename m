From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bisq-desktop: not starting
Date: Wed, 29 Jan 2025 16:51:39 +0000
Message-ID: <377770.c2622184569@nixpkgs.nixlore.dev>
In-Reply-To: <377770@nixpkgs.nixlore.dev>
References: <377770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377770#issuecomment-2622184569
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisq-desktop should have been marked as broken for NixOS 24.11 because openjfx11 was removed. See https://github.com/NixOS/nixpkgs/pull/347149

I created a Nix flake which freezes Nixpkgs, so you can still run Bisq. See https://github.com/emmanuelrosa/bisq-for-nixos
