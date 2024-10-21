From: "spdegabrielle" <spdegabrielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket compiler unable to build executables because it is misclassified as interpreter?
Date: Mon, 21 Oct 2024 12:53:21 +0000
Message-ID: <350232.c2426589486@nixpkgs.nixlore.dev>
In-Reply-To: <350232@nixpkgs.nixlore.dev>
References: <350232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350232#issuecomment-2426589486
X-GitHub-Login: spdegabrielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chez - with which racket shares the underlying compiler is classified as a compiler

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/chez/default.nix
