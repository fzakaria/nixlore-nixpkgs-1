From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: phpPackages.psysh
Date: Tue, 04 Feb 2025 14:35:42 +0000
Message-ID: <337952.c2634159187@nixpkgs.nixlore.dev>
In-Reply-To: <337952@nixpkgs.nixlore.dev>
References: <337952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337952#issuecomment-2634159187
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed. I can `nix build` and `nix run` any of these:
- nixpkgs/nixos-24.11#phpPackages.psysh
- nixpkgs/nixos-unstable#phpPackages.psysh
- nixpkgs/master#phpPackages.psysh
