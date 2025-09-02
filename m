From: "TooDistractedToFocus" <TooDistractedToFocus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Tue, 02 Sep 2025 14:53:34 +0000
Message-ID: <421549.c3245695439@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3245695439
X-GitHub-Login: TooDistractedToFocus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi i noticed this PR creates symlinks for OVMF and AAVMF but the target files for AAVMF don't actually exist in the store path linked to.
