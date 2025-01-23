From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.7 -> 2.3.0 (change default version)
Date: Thu, 23 Jan 2025 12:23:15 +0000
Message-ID: <375178.c2609675355@nixpkgs.nixlore.dev>
In-Reply-To: <375178@nixpkgs.nixlore.dev>
References: <375178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375178#issuecomment-2609675355
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still a `zfs = zfs_2_2;` in pkgs/top-level/linux-kernels.nix ; I'm not sure how that all works, but should it be kept in-sync?
