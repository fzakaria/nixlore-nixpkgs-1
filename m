From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Mon, 22 Jan 2024 09:58:18 +0000
Message-ID: <270611.c1903636365@nixpkgs.nixlore.dev>
In-Reply-To: <270611@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#issuecomment-1903636365
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because stage-1-init.sh has specific support for

Adding the prefix to the overlay component directories
https://github.com/NixOS/nixpkgs/blob/139f39716f8d6c3655714669dd26ea821a88df82/nixos/modules/system/boot/stage-1-init.sh#L390

and for creating the upper and work dirs if they don't exist
https://github.com/NixOS/nixpkgs/blob/139f39716f8d6c3655714669dd26ea821a88df82/nixos/modules/system/boot/stage-1-init.sh#L396-L402
