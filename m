From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: Use Nixpkgs' gnu-efi
Date: Tue, 04 Jun 2024 09:21:43 +0000
Message-ID: <317030.c2147035443@nixpkgs.nixlore.dev>
In-Reply-To: <317030@nixpkgs.nixlore.dev>
References: <317030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317030#issuecomment-2147035443
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oof, thanks for the quick revert :/

I can indeed reproduce this with `nix-build . -A nixosTests.boot.biosCdrom`
