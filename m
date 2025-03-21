From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin"
Date: Fri, 21 Mar 2025 18:25:23 +0000
Message-ID: <391475.c2744137895@nixpkgs.nixlore.dev>
In-Reply-To: <391475@nixpkgs.nixlore.dev>
References: <391475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391475#issuecomment-2744137895
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I’ve written the foundation for the updated file notifier in emacs, it should have way better performance for watching files and doesn’t use any of the old interfaces, it properly uses dispatch, and so the actual file descriptor count drops to zero. Perhaps there’s a better place for this discussion. Anyone?
