From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 27 Aug 2025 09:26:14 +0000
Message-ID: <393287.rc2303387743@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2303147333@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2303147333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2303387743
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py

I am just saying since this is a sensitive part of one's system to touch, a test enabling Xen with Limine (if that's possible) should be added.

When we update Limine or any other bootloader, first we run the automated tests (nixosTests.limine in this case) and then test it on our systems.
