From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Mon, 11 Mar 2024 18:05:07 +0000
Message-ID: <292667.c1989113077@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1989113077
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is worth doing tbh, but maybe we should have multiple uboot variants for boards with mixed mode (SATA/PCIe) M.2 slots? I think the Rock5B only has PCIe wired up, but the OPi5 has both and relies on software (yes, yuck) to mux them. Ideally uboot would probe both in order, but that's too much for now.
