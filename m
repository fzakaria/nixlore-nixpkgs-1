From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Thu, 10 Oct 2024 09:07:13 +0000
Message-ID: <340722.c2404530834@nixpkgs.nixlore.dev>
In-Reply-To: <340722@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#issuecomment-2404530834
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test activation-etc-overlay-mutable activation-etc-overlay-immutable systemd-initrd-simple
