From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: Use fakeroot and faketime
Date: Sun, 05 Nov 2023 17:38:25 +0000
Message-ID: <265686.c1793800010@nixpkgs.nixlore.dev>
In-Reply-To: <265686@nixpkgs.nixlore.dev>
References: <265686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265686#issuecomment-1793800010
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good catch, thank you! And welcome :-)

Just to confirm, the faketime addition is unrelated to the original issue you wanted to fix, yes? You just added faketime in order to copy what make-ext4-fs.nix had been doing, namely to improve reproducibility.

Could you perhaps include, here in the comments, a short paste of the error you encountered before you fixed the issue, for future reference?

If you have the time and energy to go the extra mile and a test (in`nixos/tests`) to ensure we will not regress on this issue, that would be extra awesome. But from my point of view (not being experienced in these parts of nixpkgs myself), this pull request is already fine to be merged as it is.
