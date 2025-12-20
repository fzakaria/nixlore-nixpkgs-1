From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Sat, 20 Dec 2025 08:24:37 +0000
Message-ID: <411517.c3677580302@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#issuecomment-3677580302
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is infinite recursion in the evaluation of `ocaml-ng.ocamlPackages_4_13.cohttp-async`. So I suspect something is wrong somewhere.

This is a problem in master. Try running  `nix build nixpkgs#ocaml-ng.ocamlPackages_4_13.cohttp-async`

I have created an issue: #472645
