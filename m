From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Tue, 06 Feb 2024 12:47:10 +0000
Message-ID: <286596.c1929455533@nixpkgs.nixlore.dev>
In-Reply-To: <286596@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#issuecomment-1929455533
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both situations break really hard when configured, so I can't image why we'd want to allow someone to enable them. Is it, because it gives people more chances to experiment with knot? Is it because then we expose the basis for the decision better (e.g. on s.n.o.)?
