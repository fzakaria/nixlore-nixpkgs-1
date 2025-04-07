From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer-daemon: 3.9.0 -> 3.10.1
Date: Mon, 07 Apr 2025 17:33:12 +0000
Message-ID: <384992.c2784087028@nixpkgs.nixlore.dev>
In-Reply-To: <384992@nixpkgs.nixlore.dev>
References: <384992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384992#issuecomment-2784087028
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any update on getting this merged? #393664 is preventing me from updating my system.

Workaround in the meantime would be to switch to an LTS Kernel (`pkgs.linuxPackages` or `pkgs.linuxPackages_6_12`). Alternatively there's also the [CachyOS LTS Kernel](https://github.com/drakon64/nixos-cachyos-kernel)
