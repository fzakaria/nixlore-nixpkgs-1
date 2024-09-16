From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Mon, 16 Sep 2024 11:59:28 +0000
Message-ID: <341867.c2352716338@nixpkgs.nixlore.dev>
In-Reply-To: <341867@nixpkgs.nixlore.dev>
References: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2352716338
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this on 24.05 with `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;`
