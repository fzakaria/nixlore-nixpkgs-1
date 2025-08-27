From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 27 Aug 2025 09:19:47 +0000
Message-ID: <393287.rc2303373503@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2303147333@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2303147333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2303373503
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py

Could you please elaborate on what you are asking here @JohnRTitor? As far as I can tell there's no tests for Limine at all, and I think that would be better approached as a separate PR. This PR is just extending the existing script.
