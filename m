From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Sun, 03 Aug 2025 18:42:48 +0000
Message-ID: <352399.c3148625240@nixpkgs.nixlore.dev>
In-Reply-To: <352399@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#issuecomment-3148625240
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latest kernel is now 6.16, perhaps that's the issue?

You are right. After updating nixpkgs, the system fails to build.

> What makes you think that? nix-instantiate --eval -A linuxKernel.packages.linux_6_15.zfs_2_3.meta.broken shows
false on current master.

Sorry about my confusion. Somehow I was unable to find out this method.
