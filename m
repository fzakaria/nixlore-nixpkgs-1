From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim
Date: Sat, 04 Nov 2023 22:28:15 +0000
Message-ID: <265510.c1793569665@nixpkgs.nixlore.dev>
In-Reply-To: <265510@nixpkgs.nixlore.dev>
References: <265510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265510#issuecomment-1793569665
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  - channels(root): `"nixos-23.05"`

Are you sure it's the channel you had problems with ? I just ran a `nix build .#neovim` on master with no issue
