From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 6.12.0 -> 6.13.0
Date: Sun, 02 Mar 2025 19:50:18 +0000
Message-ID: <383151.c2692877912@nixpkgs.nixlore.dev>
In-Reply-To: <383151@nixpkgs.nixlore.dev>
References: <383151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383151#issuecomment-2692877912
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specifically, breaks the build for any 32-bit platform.
Chimera has a patch for this: https://github.com/chimera-linux/cports/blob/master/main/xfsprogs/patches/32bit-build.patch
