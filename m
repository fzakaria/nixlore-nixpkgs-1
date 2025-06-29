From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix cross-compilation
Date: Sun, 29 Jun 2025 22:33:37 +0000
Message-ID: <419322.r2969559034@nixpkgs.nixlore.dev>
In-Reply-To: <419322@nixpkgs.nixlore.dev>
References: <419322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419322#pullrequestreview-2969559034
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nice

the emulator stuff is pretty specific to us, but upstream would probably be interested in taking the CC, AR and RANLIB changes if you get an extra moment to submit those. [looks like](https://groups.google.com/g/lp_solve/c/4GNqUKBQXnA) development has migrated to Github (CC @sergei-mironov if you want to check the validity of that post & update our sources for lp_solve if it's accurate).

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
