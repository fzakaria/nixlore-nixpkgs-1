From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Sun, 12 Nov 2023 17:26:55 +0000
Message-ID: <266990.r1726296805@nixpkgs.nixlore.dev>
In-Reply-To: <266990@nixpkgs.nixlore.dev>
References: <266990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266990#pullrequestreview-1726296805
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for catching this.

Was able to verify that the issue was broken and is now fixed on an aarch64-linux machine with `boot.loader.efi.canTouchEfiVariables = false;`.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
