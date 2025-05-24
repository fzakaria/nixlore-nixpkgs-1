From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: fails when using flake.nix from subdirectory
Date: Sat, 24 May 2025 11:00:51 +0000
Message-ID: <410473.c2906772302@nixpkgs.nixlore.dev>
In-Reply-To: <410473@nixpkgs.nixlore.dev>
References: <410473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410473#issuecomment-2906772302
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @Mic92, this seems related to https://github.com/NixOS/nixpkgs/pull/375493.

Removing those changes seems to work with https://github.com/FliegendeWurst/nixos-configuration, but I want your opinion if it is better to revert your changes or we can modify the code of `discover_git` to fix this case.
