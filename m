From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: neovim-unwrapped
Date: Fri, 21 Nov 2025 09:22:08 +0000
Message-ID: <402822.c3562126967@nixpkgs.nixlore.dev>
In-Reply-To: <402822@nixpkgs.nixlore.dev>
References: <402822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402822#issuecomment-3562126967
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, we do use a luajit that should have deterministic hash tables for codegen (https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/neovim-unwrapped/package.nix#L80) since #208103 - perhaps that got broken somewhere?
