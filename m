From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: remove `with lib;`
Date: Sat, 28 Sep 2024 20:45:24 +0000
Message-ID: <343474.c2380890594@nixpkgs.nixlore.dev>
In-Reply-To: <343474@nixpkgs.nixlore.dev>
References: <343474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343474#issuecomment-2380890594
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I have done a lot of there in the past days and I must have not payed enough attention. But to be fair, I have a nix lsp active and it did not complain because of the `with cfg;` just before that, which is exactly what this removal of broad `with lib;` is supposed to address.

> Anyway, at this point I would also do lib.mkOption and lib.types.

Done.
