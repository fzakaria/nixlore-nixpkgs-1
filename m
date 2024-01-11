From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.hierarchy-builder: 1.5.0 -> 1.7.0
Date: Thu, 11 Jan 2024 18:16:26 +0000
Message-ID: <280269.c1887711487@nixpkgs.nixlore.dev>
In-Reply-To: <280269@nixpkgs.nixlore.dev>
References: <280269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280269#issuecomment-1887711487
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my computer `nix-build -A coqPackages_8_10.interval` fails on this very branch and on nixpkgs master :thinking: :
```
checking for Bignums... no
configure: error:  *** Unable to find library Bignums (https://github.com/coq/bignums/)
error: builder for '/nix/store/fw41pgcn3iskpn0x00q9wsjhqdsqhz54-coq8.10-interval-4.5.2.drv' failed with exit code 1;
       last 10 log lines:
       > checking Coq version... 81002
       > checking for coqdep... /nix/store/1qaiwcarzryjd3z5v3afxjjxd6isinmi-coq-8.10.2/bin/coqdep
       > checking for coqdoc... /nix/store/1qaiwcarzryjd3z5v3afxjjxd6isinmi-coq-8.10.2/bin/coqdoc
       > checking for ocamlfind... /nix/store/yfpcx07848kjzlifcscj3dbpfxvwbgbz-ocaml4.09.1-findlib-1.9.6/bin/ocamlfind
       > checking for Flocq... yes
       > checking for primitive floats... no
       > checking for Ssreflect... yes
       > checking for Coquelicot... yes
       > checking for Bignums... no
       > configure: error:  *** Unable to find library Bignums (https://github.com/coq/bignums/)
```
