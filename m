From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Wed, 24 Jul 2024 07:48:56 +0000
Message-ID: <320463.c2247136575@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2247136575
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndonfris it seems like disabling logging via `fish_lsp_disabled_handlers logging` or
`fish-lsp start --disable logging` still tries to create the `logs.txt` file (which we can't do in the nix store since it's read only)

I've tried the new update and it seems to still run fine. Still have the issue of not being able to run the wasm compile step because `mkYarnPackage` seems to install the node modules in a different location tot the src
