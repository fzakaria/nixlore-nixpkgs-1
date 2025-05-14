From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 14 May 2025 03:59:09 +0000
Message-ID: <365890.rc2087985594@nixpkgs.nixlore.dev>
In-Reply-To: <365890.rc2087948792@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev> <365890.rc2087948792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#discussion_r2087985594
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/xen/0001-tools-libxl-search-PATH-for-QEMU-if-QEMU_XEN_PATH-is.patch b/pkgs/build-support/xen/0001-tools-libxl-search-PATH-for-QEMU-if-QEMU_XEN_PATH-is.patch

For better or for worse, GitHub is in the root of trust of any NixOS user. We can fetch it from Xen's GitHub mirror.
