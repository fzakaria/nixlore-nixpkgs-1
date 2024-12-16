From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: framework-tool: /dev/cros_ec not found error for most commands
Date: Mon, 16 Dec 2024 22:20:00 +0000
Message-ID: <365709.c2546968650@nixpkgs.nixlore.dev>
In-Reply-To: <365709@nixpkgs.nixlore.dev>
References: <365709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365709#issuecomment-2546968650
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_11;` to my NixOS configuration seems to get this working again; I'm not sure if there's any good way to note a package is only compatible with certain kernel versions. At the very least, maybe it would be sensible to wrap the executable with a script that checks the kernel version?
