From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 06:40:46 +0000
Message-ID: <330917.c2257583456@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2257583456
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we could choose to track the CachyOS kernels closely instead and write an `updateScript` which takes the kernel version from the PKGBUILD and whatever CachyOS/kernel-patches version is the latest. This way, the r-ryantm bot would make PRs with kernel and cachy patches versions that are definitely compatible most of the time.
