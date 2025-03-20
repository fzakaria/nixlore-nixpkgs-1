From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: 0.0.87 -> 0.0.88
Date: Thu, 20 Mar 2025 11:53:38 +0000
Message-ID: <391532.c2740184030@nixpkgs.nixlore.dev>
In-Reply-To: <391532@nixpkgs.nixlore.dev>
References: <391532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391532#issuecomment-2740184030
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the panic on aarch64-linux?

Can't seem to be able to reproduce on my local aarch64-linux VM. Seems to be related to `MultiPrinter` which we're planning to remove in the future anyhow, so I re-pushed to see if it fails again.
