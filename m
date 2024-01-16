From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubo: cleanup
Date: Tue, 16 Jan 2024 16:22:35 +0000
Message-ID: <280924.c1894078614@nixpkgs.nixlore.dev>
In-Reply-To: <280924@nixpkgs.nixlore.dev>
References: <280924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280924#issuecomment-1894078614
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> Unrelated question: what's `WARNING: may cause severe network degradation about`?

Basically, Kubo may open very many TCP and QUIC/UDP connections, which may overwhelm the connection tracking table of consumer routers.
See https://github.com/ipfs/kubo/issues/9998 and https://github.com/ipfs/kubo/issues/3320.
