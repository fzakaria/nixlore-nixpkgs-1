From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Fri, 18 Jul 2025 14:55:43 +0000
Message-ID: <420888.c3089767227@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3089767227
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could be wrong but it seemed a lot more suited to nixos-hardware to me. But I am not the arbiter of that.

I don't see any reason it couldn't be in Nixpkgs, and it would certainly be friendlier.  There's plenty of hardware-specific stuff in NixOS, and plenty of bootloaders, and that's fine, as long as it meets the same standards we'd expect for any other package.  m1n1 and the upstream u-boot support are both well in scope for Nixpkgs, so I don't see why a NixOS module to use them wouldn't be.

I see nixos-hardware more as a repository of hardware-specific quirks (recommended defaults, etc.), as well as overrides that wouldn't be suitable for Nixpkgs.  It's not that anything specific to particular hardware belongs in nixos-hardware.
