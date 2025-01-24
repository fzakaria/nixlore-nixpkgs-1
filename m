From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] no-broken-symlinks: restrict checks to symlinks pointing inside the store
Date: Fri, 24 Jan 2025 02:05:19 +0000
Message-ID: <376261.c2611389692@nixpkgs.nixlore.dev>
In-Reply-To: <376261@nixpkgs.nixlore.dev>
References: <376261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376261#issuecomment-2611389692
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM modulo comments. Are there any fixes for this we should revert after?

No fixes that I'm aware of; nothing has been merged except the main PR introducing the hook, so no quick hacks to revert yet :)
