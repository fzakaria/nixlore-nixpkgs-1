From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: drop syslinux and grub (10% savings for nixos-anywhere images)
Date: Sun, 19 May 2024 12:48:15 +0000
Message-ID: <312863.c2119226495@nixpkgs.nixlore.dev>
In-Reply-To: <312863@nixpkgs.nixlore.dev>
References: <312863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312863#issuecomment-2119226495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to me save 10% in the image used by nixos-anywhere:

Before: 363M
After: 325M
Reduction: ~10%
