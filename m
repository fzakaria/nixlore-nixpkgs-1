From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim
Date: Sun, 05 Nov 2023 23:59:12 +0000
Message-ID: <265510.c1793888904@nixpkgs.nixlore.dev>
In-Reply-To: <265510@nixpkgs.nixlore.dev>
References: <265510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265510#issuecomment-1793888904
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed over discord, issue was `programs.neovim.package = pkgs.neovim;` instead of `programs.neovim.package = pkgs.neovim-unwrapped;`
