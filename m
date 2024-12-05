From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.5 -> 1.3.6
Date: Thu, 05 Dec 2024 16:36:46 +0000
Message-ID: <361914.r2482275221@nixpkgs.nixlore.dev>
In-Reply-To: <361914@nixpkgs.nixlore.dev>
References: <361914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361914#pullrequestreview-2482275221
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Image execution tested on x86_64-linux.

Source hash checked manually using `nix-prefetch-github`.

Let's also backport to the stable release to make future security updates easier. @GaetanLepage, WDYT?

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
