From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: making sure coq master and 9.0 compile
Date: Mon, 09 Dec 2024 23:15:27 +0000
Message-ID: <363757.c2529753665@nixpkgs.nixlore.dev>
In-Reply-To: <363757@nixpkgs.nixlore.dev>
References: <363757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363757#issuecomment-2529753665
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now this errors with the following message when running `./result/bin/coqtop` :confused: 
```
Welcome to Coq 9.0+alpha
Error:
Findlib error: zarith not found in:
/nix/store/c2hwnp5ryalzz1rwldp7a87lzxaq1329-coq-dev/lib/coq/../coq-core/..
/nix/store/c2hwnp5ryalzz1rwldp7a87lzxaq1329-coq-dev/lib/coq/user-contrib/Ltac2
/nix/store/c2hwnp5ryalzz1rwldp7a87lzxaq1329-coq-dev/lib/coq/user-contrib/Ltac2/Compat
/nix/store/bj6kj93sbg5j0vgv5yrxfcq91fj9pqfi-ocaml4.14.2-findlib-1.9.8/lib/ocaml/4.14.2/site-lib
required by `coq-core.interp'
```
