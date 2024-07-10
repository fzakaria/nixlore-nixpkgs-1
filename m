From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 08:24:32 +0000
Message-ID: <325996.c2219870053@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2219870053
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can understand `knotc` is a client to `knotd` only, and that error message comes from `knotd` process - and I have no idea how to strace a server process in Nix :)
