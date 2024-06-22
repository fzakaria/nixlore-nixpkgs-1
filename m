From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `linux-zen` VP9 VAAPI decoding stutters heavily on RX 6000 series GPUs
Date: Sat, 22 Jun 2024 22:55:17 +0000
Message-ID: <269016.c2184228546@nixpkgs.nixlore.dev>
In-Reply-To: <269016@nixpkgs.nixlore.dev>
References: <269016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269016#issuecomment-2184228546
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nonetrix The NixOS documentation is extremely unhelpful as it only shows how to do it on Intel GPUs.

This is an issue tracking what ended up being an upstream issue with the VP9 decoder, however, you should check out https://wiki.archlinux.org/title/Hardware_video_acceleration it should be the best resource available for this. Otherwise I may recommend you to open a separate issue if you believe this to be an issue in NixOS itself.
