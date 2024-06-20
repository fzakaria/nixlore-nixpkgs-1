From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstar: fstar.lib not available anymore since NixOS 24.05 upgrade
Date: Thu, 20 Jun 2024 11:45:39 +0000
Message-ID: <321241.c2180474384@nixpkgs.nixlore.dev>
In-Reply-To: <321241@nixpkgs.nixlore.dev>
References: <321241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321241#issuecomment-2180474384
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to the mystery, if I add `ocamlgraph` to the list of dependencies, then `ocamlfind list` can find it without problems, so this issue seems to be specific to `fstar`.

But what's more baffling to me is that if I revert the latest `fstar` update, then the `fstar` derivation seems identical to the one I was using in NixOS 23.11 (which worked fine), and yet this issue still persists...
