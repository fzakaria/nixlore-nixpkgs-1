From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 14 May 2025 03:54:45 +0000
Message-ID: <365890.rc2087982832@nixpkgs.nixlore.dev>
In-Reply-To: <365890.rc2087948792@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev> <365890.rc2087948792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#discussion_r2087982832
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/xen/0001-tools-libxl-search-PATH-for-QEMU-if-QEMU_XEN_PATH-is.patch b/pkgs/build-support/xen/0001-tools-libxl-search-PATH-for-QEMU-if-QEMU_XEN_PATH-is.patch

It's merged and (only) on `master` of `xen.git`.

AFAIK, the mailing list archive of Xen does not have a plain patch flavor for us to fetch, and the last version I mailed in still has a flaw to fix. It's Anthony who recommitted the patch after it was rolled back, and fixed that by the way.

Their cgit instance on Xenbits seems to suffer from high load, which throws 503 errors frequently. Meanwhile, I don't know if it's proper to fetch https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff.
