From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Sat, 16 Nov 2024 17:55:11 +0000
Message-ID: <356274.c2480687457@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2480687457
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using nixvim to build neovim in my home-manager environment, but updating the nixvim hash or not updating the nixvim hash makes no difference in my result. (building 2024-11-10 hash as opposed to 2024-11-13 hash)

shouldn't this be reported to nixvim then ? if you use `nixpkgs.follows` in your flake than you can expect this kind of breakage (I am trying to stay away from the nvim treesitter code in nix so I cant comment if the error is valid sry ^^'')
