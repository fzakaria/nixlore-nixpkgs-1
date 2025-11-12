From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] uboot: alias board-specific raspberry pi aarch64 builds to generic build
Date: Wed, 12 Nov 2025 10:38:24 +0000
Message-ID: <396156.c3521254758@nixpkgs.nixlore.dev>
In-Reply-To: <396156@nixpkgs.nixlore.dev>
References: <396156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396156#issuecomment-3521254758
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we should change `nixos/modules/installer/sd-card/sd-image-aarch64.nix`.
I would keep `ubootRaspberryPi3_64bit` and `ubootRaspberryPi4_64bit` but add a note in the description to refer to `ubootRaspberryPiArm64`.
