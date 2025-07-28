From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: 0-unstable-2025-01-26 -> 0-unstable-2025-07-28
Date: Mon, 28 Jul 2025 15:48:54 +0000
Message-ID: <382355.c3127865247@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355#issuecomment-3127865247
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to lots of debugging with @whitequark, this now produces the same firmware binaries!

I'm not sure we should however merge this as-is, until we managed to iron out the [libusb timeouts](https://github.com/GlasgowEmbedded/glasgow/issues/982).
