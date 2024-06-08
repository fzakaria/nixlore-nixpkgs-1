From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p is broken when using nixpkgs.lib.nixosSystem
Date: Sat, 08 Jun 2024 15:30:24 +0000
Message-ID: <318300.c2156077376@nixpkgs.nixlore.dev>
In-Reply-To: <318300@nixpkgs.nixlore.dev>
References: <318300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318300#issuecomment-2156077376
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened _after_ I pushed a flake-built NixOS Config to my machine and it  turns out we set this new `NIX_PATH` since https://github.com/NixOS/nixpkgs/pull/254405 landed. But that PR does not enable flakes. So you get this very obscure error message.
