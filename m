From: "asayers" <asayers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram-generator: error formatting zram device
Date: Wed, 06 Aug 2025 02:50:49 +0000
Message-ID: <422415.c3157232944@nixpkgs.nixlore.dev>
In-Reply-To: <422415@nixpkgs.nixlore.dev>
References: <422415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422415#issuecomment-3157232944
X-GitHub-Login: asayers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, and adding `e2fsprogs` to `boot.initrd.systemd.extraBin` doesn't help.  I don't think the initrd has anything to do with this issue - zram-generator runs well into stage2.
