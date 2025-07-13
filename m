From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: prefer `/dev/mapper` paths for mounts
Date: Sun, 13 Jul 2025 12:18:09 +0000
Message-ID: <424814.c3067014123@nixpkgs.nixlore.dev>
In-Reply-To: <424814@nixpkgs.nixlore.dev>
References: <424814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424814#issuecomment-3067014123
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test nixos-generate-config installer.luksroot installer.luksroot-format2 installer.fullDiskEncryption installer-systemd-stage-1.luksroot installer-systemd-stage-1.luksroot-format2 systemd-initrd-luks-password
