From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/stdenv/darwin: bootstrap Darwin using update tools
Date: Sun, 23 Feb 2025 02:37:14 +0000
Message-ID: <384254.r2635390230@nixpkgs.nixlore.dev>
In-Reply-To: <384254@nixpkgs.nixlore.dev>
References: <384254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384254#pullrequestreview-2635390230
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yay!

One nit: we’re still overlaying `postLinkSignHook` in the bootstrap. We could presumably just drop the package entirely?

cc @NixOS/infra for bootstrap tools upload

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
