From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: allow specifying FirewallMark mask
Date: Sat, 27 Jul 2024 22:01:05 +0000
Message-ID: <329262.c2254264797@nixpkgs.nixlore.dev>
In-Reply-To: <329262@nixpkgs.nixlore.dev>
References: <329262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329262#issuecomment-2254264797
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, it took me a bit longer to get back to this than I hoped it would.

regarding the hex support: is there a function in nixpkgs that takes an "integer string" and parses it in the base specified by its prefix? I could mix `toIntBase10` with `trivial.fromHexString` somewhere in the file or perform the same dirty trick that [`fromHexString`](https://github.com/NixOS/nixpkgs/blob/95688d40d6fb21b5e8509b5517710b93e0a769d0/lib/trivial.nix#L1098) does to parse the number, but this feels like a fairly common thing that should already have a ready-made function, alas I was unable to find one.
