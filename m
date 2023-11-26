From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `linux-zen` VP9 VAAPI decoding stutters heavily on RX 6000 series GPUs
Date: Sun, 26 Nov 2023 14:55:31 +0000
Message-ID: <269016.c1826805435@nixpkgs.nixlore.dev>
In-Reply-To: <269016@nixpkgs.nixlore.dev>
References: <269016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269016#issuecomment-1826805435
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bad news i just got this to happen on the stock non `-zen` kernel, so this issue is likely not related to the linux-zen patchset. I will dig deeper into this, i fear another amd driver bug thats never getting resolved is at play.
