From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: remove unused dependencies
Date: Wed, 22 May 2024 06:45:12 +0000
Message-ID: <312968.c2123992999@nixpkgs.nixlore.dev>
In-Reply-To: <312968@nixpkgs.nixlore.dev>
References: <312968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312968#issuecomment-2123992999
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should apply cleanly after it's updated back. But I hope that @GaetanLepage will incorporate all changes in one PR:

* update neovim
* update parsers
* make sure that `markdown-inline` parser is named `markdown_inline.so` (see #312763) here:
https://github.com/NixOS/nixpkgs/blob/7f4c36c982a798a954a2f8643060de3a10a3bac9/pkgs/by-name/ne/neovim-unwrapped/package.nix#L92
* revise dependencies
