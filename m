From: "Avimitin" <Avimitin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: fix activation for other distro
Date: Wed, 25 Dec 2024 05:36:59 +0000
Message-ID: <367900.c2561629502@nixpkgs.nixlore.dev>
In-Reply-To: <367900@nixpkgs.nixlore.dev>
References: <367900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367900#issuecomment-2561629502
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we can just set `boot.initrd.systemd.services.initrd-nixos-activation.enable = false;` at downstream. PR closed.
