From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 16 Oct 2024 15:55:05 +0000
Message-ID: <340722.c2417247999@nixpkgs.nixlore.dev>
In-Reply-To: <340722@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#issuecomment-2417247999
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test activation-etc-overlay-mutable activation-etc-overlay-immutable systemd-initrd-simple
