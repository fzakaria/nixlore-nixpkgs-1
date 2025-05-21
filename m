From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Wed, 21 May 2025 06:24:28 +0000
Message-ID: <408631.c2896745037@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2896745037
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It points to btrfs kernel module.
I have tested linuxPackages_6_12_hardened and linuxPackages_6_12. They have the same results - 24.11 works 25.05 broken
