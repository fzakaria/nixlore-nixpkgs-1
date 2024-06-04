From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: drop syslinux and grub (10% savings for nixos-anywhere images)
Date: Tue, 04 Jun 2024 08:37:33 +0000
Message-ID: <312863.c2146939550@nixpkgs.nixlore.dev>
In-Reply-To: <312863@nixpkgs.nixlore.dev>
References: <312863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312863#issuecomment-2146939550
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais it's still unclear to me, why we have this at all? I don't see how other modules depends on this package. Bootloader modules and nixos-install will provide their own bootloader package anyway.
