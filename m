From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Mon, 04 Nov 2024 15:17:30 +0000
Message-ID: <337069.c2454987868@nixpkgs.nixlore.dev>
In-Reply-To: <337069@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#issuecomment-2454987868
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please fetch & apply [dpjudas/SurrealEngine#142](https://github.com/dpjudas/SurrealEngine/pull/142) as a `patches` entry, or bump if it gets merged before you get to it, to fix building on aarch64-linux (haven't tested running yet).

Upstream has merged and I've updated the src.

> Needs `libxkbcommon` in `buildInputs` to be happy with that search.

Added

>  the following would need to be added to `buildInputs` as well: `wayland libffi`

Added

Thank you for your detailed attention.
