From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Fri, 09 Aug 2024 11:26:07 +0000
Message-ID: <324911.c2277734510@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2277734510
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyways, while we fight off the bikeshedding, @JulienMalka, I've removed the changes to `systemd-boot`, instead using a `bash` boot builder script in the module itself. Could you review this PR again/dismiss your review?

Also, I'm still trying to [find a way](https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2275583096) to garbage-collect the boot entries when the module is disabled. Have you faced a similar issue with `systemd-boot` not cleaning up its own entries after an user disables it and switches to some other bootloader?
