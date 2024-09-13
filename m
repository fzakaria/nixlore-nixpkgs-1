From: "tomgray" <tomgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] zfs: 2.2.5 -> 2.2.6
Date: Fri, 13 Sep 2024 13:41:55 +0000
Message-ID: <340382.c2348994525@nixpkgs.nixlore.dev>
In-Reply-To: <340382@nixpkgs.nixlore.dev>
References: <340382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340382#issuecomment-2348994525
X-GitHub-Login: tomgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, I would generally recommend against using latestCompatibleLinuxPackages at all—your Kernel can (and will) go backwards at times.

This is good advice; recent wifi chipsets seem to be quite dependent on having a newer kernel version, and the recent downgrade to 6.6 on `nixos-24.05` for ZFS resulting from the deprecation of 6.8 and 6.9 broke my wifi card until I replaced my use of `latestCompatibleLinuxPackages`.
