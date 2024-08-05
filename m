From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sommelier
Date: Mon, 05 Aug 2024 20:42:19 +0000
Message-ID: <332332.c2269882772@nixpkgs.nixlore.dev>
In-Reply-To: <332332@nixpkgs.nixlore.dev>
References: <332332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332332#issuecomment-2269882772
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to wayland commit [`2a91f01`](https://gitlab.freedesktop.org/wayland/wayland/-/commit/2a91f01`) ("util: simplify wl_fixed_from_double()").  This should probably be reported to Sommelier upstream.
