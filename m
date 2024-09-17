From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-550.78
Date: Tue, 17 Sep 2024 12:16:05 +0000
Message-ID: <341844.c2355561364@nixpkgs.nixlore.dev>
In-Reply-To: <341844@nixpkgs.nixlore.dev>
References: <341844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341844#issuecomment-2355561364
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it means we need something like `zfs.latestCompatibleLinuxPackages` for nvidia.
Or even some new construct that could allow specifying multiple latest compatible version and automatically use the most appropriate version.

I'm personally using both `nvidia` and `zfs` at the same time, so I would like my kernel to be the latest compatible with both.
