From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/filesystems: mounting file system by label when that label contains spaces fails
Date: Sat, 07 Dec 2024 14:20:18 +0000
Message-ID: <362542.c2525185676@nixpkgs.nixlore.dev>
In-Reply-To: <362542@nixpkgs.nixlore.dev>
References: <362542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362542#issuecomment-2525185676
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what happens if you just run `mount -a`? by the spec everything _should_ be working with `/etc/fstab`... but we only see `systemd` errors - let's confirm that `mount -a -v` is also not working and get the logs from that... the errors `mount` produces should hopefully give us some hints
