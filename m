From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix electron wrappers to use makeShellWrapper
Date: Thu, 06 Jun 2024 13:38:00 +0000
Message-ID: <316961.c2152536408@nixpkgs.nixlore.dev>
In-Reply-To: <316961@nixpkgs.nixlore.dev>
References: <316961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316961#issuecomment-2152536408
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good, that reasoning is sound and I seem to have lost the Matrix logs where I previously discussed it elsewhere. I only recently moved to wayland so I am able to test those use cases now. Package built and basic launch / chat worked as expected, logs show wayland being detected correctly (only poked at armcord, not goofcord).

Result of `nixpkgs-review pr 316961` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- armcord
- goofcord
