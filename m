From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 13:25:00 +0000
Message-ID: <386368.c2692732792@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2692732792
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome work, thanks! I'll be reviewing this in greater detail soon.

Consider putting `/nixos/modules/system/boot/loader/limine` in `ci/OWNERS`, and maybe ask limine package maintainers (@phip1611 @surfaceflinger and me) if they'd be interested in maintaining the nixos option too. Personally I'm interested in helping maintain this option if that's fine.

Also, I only skimmed through the patch so sorry if I missed it, is there anything preventing the limine module from taking in some `entries` or `extraEntries` for adding boot entries to limine's config? This would be useful for people who dual-boot and people who test homebrew kernels on their systems. I have some code in one of my projects, [nixstrap](https://sr.ht/~asya/nixstrap), that might prove useful for generating arbitrary entries and sub-entries from an attrset.
