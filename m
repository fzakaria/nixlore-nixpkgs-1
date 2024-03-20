From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lua*Packages.mimetypes
Date: Wed, 20 Mar 2024 10:05:26 +0000
Message-ID: <297143.c2009183538@nixpkgs.nixlore.dev>
In-Reply-To: <297143@nixpkgs.nixlore.dev>
References: <297143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297143#issuecomment-2009183538
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for instance you can review https://github.com/NixOS/nixpkgs/pull/297258 see if that helps. 
You can `nix-shell -p luarocks-nix` then call `luarocks nix rest.nvim` to regenerate the rest.nvim rockspec, put it in pkgs/development/lua-modules/generated-packages.nix and check if it builds / what is missing.
