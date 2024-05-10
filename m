From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uboot: 2023.07.02 -> 2024.01 bad instruction when run with qemu
Date: Fri, 10 May 2024 18:35:43 +0000
Message-ID: <309137.c2105090235@nixpkgs.nixlore.dev>
In-Reply-To: <309137@nixpkgs.nixlore.dev>
References: <309137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309137#issuecomment-2105090235
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this will need to be fixed upstream in u-boot, but the fact that is NixOS-specific is that 23.11's `ubootQemuAarch64` works with XHCI and master's/presumably 24.05's will not (so finding this issue might wind up helping someone out).
