From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 24.06.2 -> 24.06.3, rust 1.80 fix
Date: Sat, 10 Aug 2024 13:05:05 +0000
Message-ID: <333602.r2231433611@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602#pullrequestreview-2231433611
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we can ignore the failing test unless it breaks on Hydra; it’s probably just flakiness that ofborg happened to stumble upon. The patch doesn’t meaningfully increase repository size, and it’s temporary, so I’m fine with keeping it. Thanks for working on this!

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
