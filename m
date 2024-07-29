From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 21:49:19 +0000
Message-ID: <313497.c2257069520@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2257069520
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also is there really no better option than relying on resholve? It uses _python 2_ of all things...

oh this is oil shell's fault. i thought they had forked Python 2 or something for their purposes. not quite certain but whatever they're up to it's strange.

someone should probably rewrite the whole thing in haskell using shellcheck's parser instead or so, if that's not already happened.
