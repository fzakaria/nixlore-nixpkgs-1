From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Sat, 02 Mar 2024 19:19:09 +0000
Message-ID: <292667.c1974884241@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1974884241
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually @thefossguy I noticed there are some new versions used and tested:

https://github.com/nabam/nixos-rockchip/blob/main/pkgs/uboot-rockchip.nix#L83-L84

Not sure if soquartz support is intended though. This is probably a different aim to your PR.

But in adding this you'll also be supporting these boards: https://github.com/nabam/nixos-rockchip/tree/main?tab=readme-ov-file#supported-boards
