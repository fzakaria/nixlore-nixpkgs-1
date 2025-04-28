From: "pigsinablanket" <pigsinablanket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Mon, 28 Apr 2025 16:27:28 +0000
Message-ID: <391329.c2835817431@nixpkgs.nixlore.dev>
In-Reply-To: <391329@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#issuecomment-2835817431
X-GitHub-Login: pigsinablanket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested enabling ~~zram~~ zswap with `boot.kernel.sysfs.module.zswap.parameters.enabled = 1;` and it worked and was persistent through a reboot.
