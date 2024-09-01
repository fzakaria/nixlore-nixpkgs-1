From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.graphrag: 0.3.1 -> 0.3.2
Date: Sun, 01 Sep 2024 03:26:07 +0000
Message-ID: <337838.c2323145665@nixpkgs.nixlore.dev>
In-Reply-To: <337838@nixpkgs.nixlore.dev>
References: <337838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337838#issuecomment-2323145665
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure who would use python2 now.
I don't think we need `future`.

https://pypi.org/project/future/

> future is the missing compatibility layer between Python 2 and Python 3. It allows you to use a single, clean Python 3.x-compatible codebase to support both Python 2 and Python 3 with minimal overhead.

> The imports have no effect on Python 3. On Python 2, they shadow the corresponding builtins, which normally have different semantics on Python 3 versus 2, to provide their Python 3 semantics.
