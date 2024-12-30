From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.smtcoq: don't build currently-broken specific veriT
Date: Mon, 30 Dec 2024 08:40:12 +0000
Message-ID: <369217.c2565177069@nixpkgs.nixlore.dev>
In-Reply-To: <369217@nixpkgs.nixlore.dev>
References: <369217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369217#issuecomment-2565177069
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl CI green both here and on https://github.com/coq-community/coq-nix-toolbox/pull/307

As a longer term solution, we'll probably need an update of https://www.lri.fr/~keller/Documents-recherche/Smtcoq/veriT9f48a98.tar.gz (FWIW `nix-build -A veriT` perfectly works on master, cc @ckeller )
