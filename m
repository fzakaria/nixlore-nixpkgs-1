From: "petm5" <petm5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: follow systemd /run propagation
Date: Sat, 10 May 2025 16:44:29 +0000
Message-ID: <405687.c2869010116@nixpkgs.nixlore.dev>
In-Reply-To: <405687@nixpkgs.nixlore.dev>
References: <405687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405687#issuecomment-2869010116
X-GitHub-Login: petm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to `github:petm5/nixpkgs/fix-init-run-mount#nixosTests.systemd-initrd-credentials`. The check fails without the fix in 769b659. (Compare against `github:petm5/nixpkgs/fix-init-run-mount-reverted#nixosTests.systemd-initrd-credentials`)
