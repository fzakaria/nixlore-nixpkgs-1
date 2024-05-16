From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.9.5 -> 0.10.0
Date: Thu, 16 May 2024 22:16:59 +0000
Message-ID: <311047.c2116296531@nixpkgs.nixlore.dev>
In-Reply-To: <311047@nixpkgs.nixlore.dev>
References: <311047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311047#issuecomment-2116296531
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one should run pkgs/by-name/ne/neovim-unwrapped/update-treesitter-parsers.py when updating neovim. I haven't tried running the test suite in the derivation in a while. Could be worth enabling it again to find out such issues.
