From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: fails checkhealth because 'modifiable' is off
Date: Sat, 29 Mar 2025 13:39:36 +0000
Message-ID: <394243.c2763368886@nixpkgs.nixlore.dev>
In-Reply-To: <394243@nixpkgs.nixlore.dev>
References: <394243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394243#issuecomment-2763368886
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't replicate this when running `nvim - u NONE`.
I think that `nvim --clean` still loads your plugins. Hence, the error you are getting is not a neovim issue but a `lspconfig`'s one (as highlighted by @pietroalbini.

I will be then closing this. Feel free to re-open if I am wrong and there is an actual problem at the neovim level.

EDIT: Actually, I still have no error when running `nix run nixpkgs/nixos-unstable#neovim -- --clean`.
