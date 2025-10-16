From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] uboot: alias board-specific raspberry pi aarch64 builds to generic build
Date: Thu, 16 Oct 2025 08:28:35 +0000
Message-ID: <396156.c3409776636@nixpkgs.nixlore.dev>
In-Reply-To: <396156@nixpkgs.nixlore.dev>
References: <396156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396156#issuecomment-3409776636
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move the declaration of `ubootRaspberryPiArm64` above `ubootRaspberryPiZero` so that it is alphabetically sorted.
Please also add `ubootRaspberryPiArm64` to `pkgs/top-level/all-packages.nix`.
