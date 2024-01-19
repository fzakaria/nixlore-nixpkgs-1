From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature] Shell completions for zig compiler
Date: Fri, 19 Jan 2024 08:34:47 +0000
Message-ID: <281900.c1899976891@nixpkgs.nixlore.dev>
In-Reply-To: <281900@nixpkgs.nixlore.dev>
References: <281900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281900#issuecomment-1899976891
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! There already is the package [`zig-shell-completions`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/compilers/zig/shell-completions.nix#L37), which seems to be just what you want.

The [`zig`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/compilers/zig/generic.nix#L64) package should really only provide the toolchain, as one should be able to get only the toolchain, without any additional bloat that might not be required.
