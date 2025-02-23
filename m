From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/stdenv/darwin: bootstrap Darwin using update tools
Date: Sun, 23 Feb 2025 07:13:22 +0000
Message-ID: <384254.c2676669491@nixpkgs.nixlore.dev>
In-Reply-To: <384254@nixpkgs.nixlore.dev>
References: <384254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384254#issuecomment-2676669491
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One nit: we’re still overlaying `postLinkSignHook` in the bootstrap. We could presumably just drop the package entirely?

Done. I dropped it. It didn’t even cause rebuilds for me because it’s unused.
