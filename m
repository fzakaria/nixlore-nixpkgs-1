From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Tue, 17 Sep 2024 00:41:10 +0000
Message-ID: <341867.c2354273268@nixpkgs.nixlore.dev>
In-Reply-To: <341867@nixpkgs.nixlore.dev>
References: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2354273268
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happened to me with with `https://releases.nixos.org/nixos/24.05/nixos-24.05.4974.8f7492cce289/nixexprs.tar.xz` and with the `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;`

jeff84s comment of manually selecting the package version appears to be a temporary fix: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2353605065
