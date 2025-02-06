From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add lsof dependency on darwin
Date: Thu, 06 Feb 2025 17:29:14 +0000
Message-ID: <375407.c2640541120@nixpkgs.nixlore.dev>
In-Reply-To: <375407@nixpkgs.nixlore.dev>
References: <375407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375407#issuecomment-2640541120
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to recreate the issue on my macbook. Manually removed both `/usr/sbin` and `/run/current-system/sw` from `PATH`, verified it couldn't find `lsof` with a `which` and ran `./run/current-system/sw/bin/tailscale status and login` and it worked.
