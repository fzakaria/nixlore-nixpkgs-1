From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer-daemon: fix notifications
Date: Sun, 12 Nov 2023 03:19:14 +0000
Message-ID: <266009.c1806987567@nixpkgs.nixlore.dev>
In-Reply-To: <266009@nixpkgs.nixlore.dev>
References: <266009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266009#issuecomment-1806987567
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266009` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- openrazer-daemon (python311Packages.openrazer-daemon)
- openrazer-daemon.dist (python311Packages.openrazer-daemon.dist)
- openrazer-daemon.man (python311Packages.openrazer-daemon.man)
- polychromatic
- python310Packages.openrazer
- python310Packages.openrazer-daemon
- python310Packages.openrazer-daemon.dist
- python310Packages.openrazer-daemon.man
- python310Packages.openrazer.dist
- python311Packages.openrazer
- python311Packages.openrazer.dist

It is indeed optionally used in `misc/battery_notifier.py`
