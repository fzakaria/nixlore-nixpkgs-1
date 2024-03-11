From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update pkgs/build-support/coq/default.nix to match new best practices
Date: Mon, 11 Mar 2024 22:19:41 +0000
Message-ID: <294372.c1989545601@nixpkgs.nixlore.dev>
In-Reply-To: <294372@nixpkgs.nixlore.dev>
References: <294372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294372#issuecomment-1989545601
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, please note that the documentation on how to use this, is there: https://nixos.org/manual/nixpkgs/stable/#coq-packages-attribute-sets-coqpackages, so I would advocate for making a reference to this and documenting essentially the implementation details inside  `pkgs/build-support/coq/default.nix`  itself.
