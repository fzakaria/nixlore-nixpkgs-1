From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] uboot: alias board-specific raspberry pi aarch64 builds to generic build
Date: Sun, 09 Nov 2025 11:15:05 +0000
Message-ID: <396156.c3508012015@nixpkgs.nixlore.dev>
In-Reply-To: <396156@nixpkgs.nixlore.dev>
References: <396156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396156#issuecomment-3508012015
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of keeping them.
I don't know the tradeoffs involved with the generic config. I'm sure there is a reason U-Boot carries the board-specific versions as well as the generic one.
`nixos/modules/installer/sd-card/sd-image-aarch64.nix` also relies on `ubootRaspberryPi3_64bit` and `ubootRaspberryPi4_64bit` and I don't want to change it.
Let's let the users decide, which one they want to use and not make the decision for them.
