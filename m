From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim 9 configuration desperately needs to be reworked
Date: Fri, 04 Jul 2025 07:58:04 +0000
Message-ID: <421913.c3034890226@nixpkgs.nixlore.dev>
In-Reply-To: <421913@nixpkgs.nixlore.dev>
References: <421913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421913#issuecomment-3034890226
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know nothing about vim9script but the complaints seem valid. The neovim and vim configuration schemes are sufficiently separated these days that I believe the vim changes can be done with no impact on neovim (and one can run the tests via `nix-build -A neovim.tests`).
