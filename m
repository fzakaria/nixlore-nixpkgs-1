From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymc: 5.14.0 -> 5.15.0
Date: Mon, 20 May 2024 09:27:15 +0000
Message-ID: <311383.c2120049385@nixpkgs.nixlore.dev>
In-Reply-To: <311383@nixpkgs.nixlore.dev>
References: <311383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311383#issuecomment-2120049385
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a hash mismatch on pymc.

```
error: hash mismatch in fixed-output derivation '/nix/store/sly7d0mn331ip9a9y8jdpqzbfrj3mjb9-source.drv':
         specified: sha256-KJXQz7LES3AqLkq5FPnaECraYSM4vfuDyfRJSclz1RQ=
            got:    sha256-9AqnJOm0yQOOoksg1lpI4EcduU5xDjnIplOzVJIwQFo=
