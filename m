From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.14 -> 6.15
Date: Wed, 25 Jun 2025 13:07:38 +0000
Message-ID: <419375.c3004709428@nixpkgs.nixlore.dev>
In-Reply-To: <419375@nixpkgs.nixlore.dev>
References: <419375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419375#issuecomment-3004709428
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nixosTests.installer.btrfsSubvolEscape nixosTests.btrbk

@ofborg build nixosTests.systemd-initrd-btrfs-raid nixosTests.swap-file-btrfs
